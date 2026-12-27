#!/bin/sh
# What build.sh runs in the container.
set -eu
for key in /usr/share/guix/*.pub; do guix archive --authorize < "$key"; done
guix-daemon --build-users-group=guixbuild > /var/log/guix-daemon.log 2>&1 &
for i in 1 2 3 4 5 6 7 8 9 10; do
    [ ! -S /var/guix/daemon-socket/socket ] || break
    sleep 1
done
[ -S /var/guix/daemon-socket/socket ] || { cat /var/log/guix-daemon.log >&2; exit 1; }

# With the tarball in the store, Guix has no need to download it. With another
# checksum it would, and test that one.
if [ -n "$name" ]; then
    sha256=$(sha256sum "/source/$name" | cut -d ' ' -f 1)
    grep -q "\"$sha256\"" /guix/channel/gerbil/packages/gerbil.scm || {
        echo "$name isn't the tarball of the package: first run release.sh with it" >&2
        exit 1
    }
    guix download "file:///source/$name"
fi

guix lint --no-network -L /guix/channel gerbil
guix build -L /guix/channel --cores="$jobs" gerbil
# --pure: only what the package brings. First without even coreutils.
guix shell --pure -L /guix/channel gerbil bash-minimal -- bash -euc '
    cd /tmp; echo "(export main) (def (main) (displayln \"hello\"))" > alone.ss
    gxc -exe -o alone alone.ss; [ "$(./alone)" = hello ]'
guix shell --pure -L /guix/channel gerbil node bash-minimal coreutils \
    -- bash /guix/check.sh
