#!/bin/sh
# Publish images of Gerbil to container registries.
#
# usage: dist/container/publish.sh TAG DIR [IMAGE...]
#
# DIR has the images: DISTRO-ARCH.tar.gz, from `make DISTRO-archive`. Those of
# one distribution become one image for all their architectures.
#
# Without IMAGE it asks: Docker Hub, GitHub, Quay, and any other registry, each
# with its login. With names, such as ghcr.io/me/gerbil, it asks nothing and uses
# the logins that podman or docker has already; that is for scripts.
#
# A token that you type is only for this run. It isn't saved, shown, or given on
# a command line.
#
# $docker is podman or docker; $latest=no leaves out the tags without a version.
set -eu

die() { echo "publish: $*" >&2; exit 1; }
[ $# -ge 2 ] || { sed -n 's/^# \{0,1\}//; 2,17p' "$0" >&2; exit 2; }
tag=$1
dir=$(cd "$2" && pwd)
shift 2
version=${tag#v}
latest=${latest:-yes}
# "Latest" is for releases
case $version in *-*) latest=no ;; esac
docker=${docker:-$(command -v podman >/dev/null 2>&1 && echo podman || echo docker)}
case $("$docker" --version) in *[Pp]odman*) engine=podman ;; *) engine=docker ;; esac

distros=$(cd "$dir" && for file in *-*.tar.gz; do
    [ ! -f "$file" ] || echo "${file%-*}"; done | sort -u)
[ -n "$distros" ] || die "no images in $dir"

work=$(mktemp -d)
echo_off=
cleanup() {
    [ -z "$echo_off" ] || stty echo
    rm -rf "$work"
}
trap cleanup EXIT
trap 'exit 130' INT TERM HUP
: > "$work/images"

# Every registry that gets a typed login has a directory with only that login.
# Without one, the program looks where it always does.
with_login() { # NUMBER COMMAND...
    login=$work/login-$1
    shift
    if [ -d "$login" ]; then
        REGISTRY_AUTH_FILE="$login/config.json" DOCKER_CONFIG="$login" "$@"
    else
        "$@"
    fi
}

# the user that is signed in to a registry already, if the program can tell
signed_in() { [ $engine = podman ] && podman login --get-login "$1" 2>/dev/null; }

add_image() { # IMAGE
    case $1 in
        *[!a-z0-9._/:-]* | */ | /* | *//*) echo "  $1 isn't the name of an image" >&2; return 1 ;;
        */*:*) echo "  give $1 without a tag" >&2; return 1 ;;
    esac
    case ${1%%/*} in
        "$1") echo "  $1 has no registry; for Docker Hub it is docker.io/NAME/$1" >&2; return 1 ;;
        *.* | *:* | localhost) ;;
        *) echo "  $1 has no registry; for Docker Hub it is docker.io/$1" >&2; return 1 ;;
    esac
    count=$((count + 1))
    echo "$count $1" >> "$work/images"
}

ask() { # QUESTION DEFAULT; sets answer
    printf '%s%s: ' "$1" "${2:+ [$2]}"
    IFS= read -r answer || die "no answer"
    answer=${answer:-$2}
}

ask_registry() { # IMAGE HINT
    while :; do
        ask "  image" "$1"
        [ -n "$answer" ] || return 0
        if add_image "$answer"; then break; fi
    done
    host=${answer%%/*}
    user=$(signed_in "$host") || user=
    if [ -n "$user" ]; then
        ask "  signed in to $host as $user; use that? (y/n)" y
        case $answer in [Yy]*) return 0 ;; esac
    fi
    mkdir "$work/login-$count"
    echo '{}' > "$work/login-$count/config.json"
    [ -z "$2" ] || echo "  $2"
    while :; do
        ask "  user" ""
        user=$answer
        printf '  token or password, not shown: '
        echo_off=yes
        stty -echo
        IFS= read -r token || token=
        stty echo
        echo_off=
        echo
        if printf '%s' "$token" |
            with_login "$count" "$docker" login --username "$user" --password-stdin "$host"
        then
            token=
            return 0
        fi
        token=
        ask "  try again? (y/n)" y
        case $answer in [Yy]*) ;; *) break ;; esac
    done
    sed -i.old '$d' "$work/images"
    count=$((count - 1))
    rm -rf "$work/login-$((count + 1))"
}

count=0
if [ $# -gt 0 ]; then
    for image; do add_image "$image" || exit 2; done
else
    [ -t 0 ] || die "no terminal to ask on; give the names of the images"
    echo "Gerbil $version for:" $distros
    echo "Where should the images go? Enter means no."
    ask "Docker Hub? (y/n)" ""
    case $answer in [Yy]*) ask_registry docker.io/gerbil/gerbil \
        "a token with write access: https://app.docker.com/settings/personal-access-tokens" ;; esac
    ask "GitHub? (y/n)" ""
    case $answer in [Yy]*) ask_registry ghcr.io/mighty-gerbils/gerbil \
        "a classic token with write:packages: https://github.com/settings/tokens" ;; esac
    ask "Quay? (y/n)" ""
    case $answer in [Yy]*) ask_registry quay.io/gerbil/gerbil \
        "a robot account that may write, or an encrypted password: https://quay.io" ;; esac
    while :; do
        ask "Another registry? (y/n)" ""
        case $answer in [Yy]*) ;; *) break ;; esac
        echo "  for example registry.example.org/me/gerbil"
        ask_registry "" ""
    done
fi
[ -s "$work/images" ] || { echo "Nothing to publish."; exit 0; }

# the tags of a distribution: Debian is also the one without a name
tags_of() {
    echo "$version-$1"
    [ "$latest" = no ] || echo "$1"
    [ "$1" = debian ] || return 0
    echo "$version"
    [ "$latest" = no ] || echo latest
}

if [ $# -eq 0 ]; then
    echo
    while read -r number image; do
        for distro in $distros; do
            for t in $(tags_of "$distro"); do echo "  $image:$t"; done
        done
    done < "$work/images"
    ask "Publish these? (y/n)" ""
    case $answer in [Yy]*) ;; *) echo "Nothing was published."; exit 0 ;; esac
fi

# One image for all architectures, under one tag
push_list() { # NUMBER IMAGE:TAG PART...
    number=$1 list=$2
    shift 2
    if [ $engine = podman ]; then
        podman manifest rm "$list" >/dev/null 2>&1 || :
        podman manifest create "$list" >/dev/null &&
        for part; do
            with_login "$number" podman manifest add "$list" "docker://$part" >/dev/null || return 1
        done &&
        with_login "$number" podman manifest push --all "$list" "docker://$list" || return 1
        podman manifest rm "$list" >/dev/null
    else
        rm -rf "$work/manifests"
        # docker itself allows a registry on this machine without TLS; this doesn't
        case $list in localhost:* | 127.*) insecure=--insecure ;; *) insecure= ;; esac
        with_login "$number" docker manifest create $insecure --amend "$list" "$@" >/dev/null &&
        with_login "$number" docker manifest push $insecure --purge "$list" || return 1
    fi
}

publish_distro() { # NUMBER IMAGE DISTRO
    number=$1 image=$2 distro=$3
    # The files load under the name of a local build. Put that one back after.
    local=localhost/gerbil/$distro:$tag
    before=$("$docker" image inspect --format '{{.Id}}' "$local" 2>/dev/null) || before=
    set --
    for file in "$dir/$distro"-*.tar.gz; do
        arch=$(basename "$file" .tar.gz)
        arch=${arch##*-}
        part=$image:$version-$distro-$arch
        # both architectures have the same name in their files
        "$docker" load -i "$file" >/dev/null &&
        "$docker" tag "$local" "$part" &&
        with_login "$number" "$docker" push "$part" || return 1
        if [ -n "$before" ]; then
            "$docker" tag "$before" "$local"
            "$docker" rmi "$part" >/dev/null || :
        else
            "$docker" rmi "$part" "$local" >/dev/null || :
        fi
        set -- "$@" "$part"
    done
    for t in $(tags_of "$distro"); do
        push_list "$number" "$image:$t" "$@" || return 1
        echo "published $image:$t"
    done
}

# One registry that fails doesn't stop the others.
failed=
while read -r number image <&3; do
    for distro in $distros; do
        publish_distro "$number" "$image" "$distro" || {
            echo "publish: $distro didn't get to $image" >&2
            failed="$failed $image:$version-$distro"
        }
    done
done 3< "$work/images"
[ -z "$failed" ] || die "not published:$failed"
