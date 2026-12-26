#!/bin/sh
# Tests `release.sh draft` with a stand-in for fj, which keeps the release page in files.
# It needs jq and sha256sum, and no network. usage: sh release-test.sh
set -eu
cd "$(dirname "$0")"
release=$PWD/release.sh
T=$(mktemp -d "${TMPDIR:-/tmp}/release-test.XXXXXX")
trap 'rm -rf "$T"' EXIT
mkdir "$T/bin" "$T/files"
export T PATH="$T/bin:$PATH"

cat > "$T/bin/fj" <<'S'
#!/bin/sh
# fj -H HOST COMMAND...; every write is a line in $T/writes
shift 2
save() { cat > "$T/page.new" && mv "$T/page.new" "$T/page"; }
case "$1 $2" in
"api --all") cat "$T/page" ;;
"release create")
    echo create >> "$T/writes"
    echo '[{"tag_name":"v9.9","name":"R","draft":true,"assets":[]}]' | save ;;
"release replace")
    file=$6
    [ ! -f "$T/broken" ] || { echo "the network is down" >&2; exit 1; }
    echo "upload $file" >> "$T/writes"
    jq -c --arg name "$file" --argjson size "$(($(wc -c < "$file")))" \
        '.[0].assets |= (map(select(.name != $name)) + [{name: $name, size: $size}])' "$T/page" | save ;;
*) echo "fj: unexpected: $*" >&2; exit 1 ;;
esac
S
chmod +x "$T/bin/fj"

failed=0
draft() { # NAME STATUS TEXT WRITES: run it, and compare the status, a text in the output and the writes
    : > "$T/writes"
    status=0
    sh "$release" draft v9.9 x/y R "$T/files" > "$T/output" 2>&1 || status=$?
    writes=$(sed 's/^upload //' "$T/writes" | tr '\n' ' ')
    if [ "$status" = "$2" ] && grep -qF -e "$3" "$T/output" && [ "$writes" = "$4" ]; then
        echo "ok    $1"
    else
        echo "FAIL  $1: status $status, writes: $writes"
        sed 's/^/      /' "$T/output"
        failed=1
    fi
}
silent() { # NAME TEXT: the last output must not have TEXT
    if grep -qF -e "$2" "$T/output"; then echo "FAIL  $1"; failed=1; else echo "ok    $1"; fi
}

echo '[]' > "$T/page"
echo one > "$T/files/a.tar.gz"
echo two > "$T/files/b.rpm"
(cd "$T/files" && sha256sum a.tar.gz b.rpm > SHA256SUMS)
all='a.tar.gz b.rpm SHA256SUMS '

touch "$T/broken"
draft "an upload that fails" 1 "the network is down" "create "
rm "$T/broken"

# from here the draft exists
echo stray > "$T/files/c.deb"
draft "a stray file" 1 "c.deb isn't in SHA256SUMS" ""
mv "$T/files/c.deb" "$T/files/.c.deb"
draft "a hidden stray file" 1 ".c.deb isn't in SHA256SUMS" ""
rm "$T/files/.c.deb"
mkdir "$T/files/c"
draft "a stray directory" 1 "c isn't in SHA256SUMS" ""
rmdir "$T/files/c"

mv "$T/files/b.rpm" "$T/b.rpm"
draft "a missing file" 1 "b.rpm is missing" ""
echo other > "$T/files/b.rpm"
draft "a changed file" 1 "SHA256SUMS is out of date" ""
mv "$T/b.rpm" "$T/files/b.rpm"
mv "$T/files/SHA256SUMS" "$T/SHA256SUMS"
draft "no SHA256SUMS" 1 "there is no SHA256SUMS" ""
mv "$T/SHA256SUMS" "$T/files/SHA256SUMS"

draft "a valid retry" 0 "has every file of SHA256SUMS" "$all"
silent "nothing extra on the draft" "Nothing checked them"
draft "again" 0 "has every file of SHA256SUMS" "$all"

jq -c '.[0].assets += [{name: "old.zip", size: 3}]' "$T/page" > "$T/page.new"
mv "$T/page.new" "$T/page"
draft "an extra file on the draft" 0 "Nothing checked them" "$all"
grep -qx '  old.zip' "$T/output" || { echo "FAIL  it isn't named"; failed=1; }

jq -c '.[0].draft = false' "$T/page" > "$T/page.new"
mv "$T/page.new" "$T/page"
draft "published already" 1 "is published" ""
exit $failed
