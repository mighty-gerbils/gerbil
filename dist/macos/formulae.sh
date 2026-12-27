#!/bin/sh
# Write the other formulae of the tap from gerbil-scheme.rb, the one to edit.
#
# usage: dist/macos/formulae.sh release            gerbil-scheme-with-ssl
#        dist/macos/formulae.sh staging REVISION   gerbil-scheme-staging and
#                                                  gerbil-scheme-staging-with-ssl
#
# Those with-ssl have an OpenSSL of their own instead of Homebrew's, and Apple's
# clang instead of GCC, so that they need no other package. The staging ones are
# for a revision that is on git.cons.io already, not for a release.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
formula=$here/homebrew/Formula
openssl_url=https://github.com/openssl/openssl/releases/download/openssl-4.1.1/openssl-4.1.1.tar.gz
openssl_sha256=cb6a1080edd2f71fd0cf785d57df479fe67998aa166151f407cb50e50db8fc62

# formula CLASS NAME: from the standard input, without what is only for one formula
formula() {
    others=
    for other in gerbil-scheme gerbil-scheme-with-ssl gerbil-scheme-staging gerbil-scheme-staging-with-ssl; do
        [ "$other" = "$2" ] ||
            others="$others  conflicts_with \"$other\", because: \"both install the same programs\"\\
"
    done
    sed -e "s/^class [A-Za-z]* </class $1 </" \
        -e '/^  bottle do$/,/^  end$/d' -e '/^  revision /d' -e '/^  conflicts_with /d' \
        -e "s/^  def install\$/$others\\
&/" | cat -s
}

with_ssl() {
    sed -e '/^  # GCC makes faster programs/,/^  end$/d' \
        -e 's/^  desc "Opinionated dialect of Scheme designed for \(.*\)"$/  desc "Scheme for \1, with its own OpenSSL"/' \
        -e 's/^  depends_on "openssl@4"$/  depends_on :macos/' \
        -e "s|^  def install\$|  resource \"openssl\" do\\
    url \"$openssl_url\"\\
    sha256 \"$openssl_sha256\"\\
  end\\
\\
&\\
    # Shared, because several modules of Gerbil link with it and have to use the\\
    # same one. The certificates are those of macOS.\\
    openssl = libexec/\"openssl\"\\
    resource(\"openssl\").stage do\\
      arch = Hardware::CPU.arm? ? \"arm64\" : \"x86_64\"\\
      system \"./Configure\", \"darwin64-#{arch}-cc\", \"--prefix=#{openssl}\", \"--openssldir=/etc/ssl\",\\
                            \"--libdir=lib\", \"shared\", \"no-tests\", \"no-apps\"\\
      system \"make\"\\
      system \"make\", \"install_dev\"\\
    end\\
    rm Dir[openssl/\"lib/*.a\"]\\
    ENV.prepend_path \"PKG_CONFIG_PATH\", openssl/\"lib/pkgconfig\"\\
|"
}

case ${1:-} in
release)
    [ $# -eq 1 ] || { echo "usage: $0 release" >&2; exit 2; }
    formula GerbilSchemeWithSsl gerbil-scheme-with-ssl < "$formula/gerbil-scheme.rb" |
        with_ssl | cat -s > "$formula/gerbil-scheme-with-ssl.rb"
    ;;
staging)
    [ $# -eq 2 ] || { echo "usage: $0 staging REVISION" >&2; exit 2; }
    revision=$(git -C "$here" rev-parse --verify "$2^{commit}")
    # v0.19-dev-188-g1a58958a3 is version 0.19-dev.188
    version=$(git -C "$here" describe --tags "$revision" |
        sed -E 's/^v//; s/-([0-9]+)-g[0-9a-f]+$/.\1/')
    formula GerbilSchemeStaging gerbil-scheme-staging < "$formula/gerbil-scheme.rb" | sed \
        -e 's/^  desc "\(.*\)"$/  desc "\1 (staging)"/' \
        -e "s|^  url \".*\"|  url \"https://git.cons.io/mighty-gerbils/gerbil.git\",\\
      revision: \"$revision\"\\
  version \"$version\"|" \
        -e '/^  sha256 /d' -e '/^  head /d' -e '/^  livecheck do$/,/^  end$/d' |
        cat -s > "$formula/gerbil-scheme-staging.rb"
    formula GerbilSchemeStagingWithSsl gerbil-scheme-staging-with-ssl \
        < "$formula/gerbil-scheme-staging.rb" |
        with_ssl | cat -s > "$formula/gerbil-scheme-staging-with-ssl.rb"
    echo "staging $version: revision $revision"
    ;;
*)
    sed -n 's/^# \{0,1\}//; 2,10p' "$0" >&2
    exit 2
    ;;
esac
