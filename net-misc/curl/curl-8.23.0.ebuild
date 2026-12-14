EAPI=8

LICENSE=""

DESCRIPTION="The cURL package contains a utility and a library used for transferring files with URL syntax"

HOMEPAGE="https://curl.se"

SRC_URI="https://curl.se/download/curl-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-libs/zlib
    dev-libs/openssl
    net-dns/libidn2
    app-arch/zstd
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-lang/perl
    dev-util/pkgconf
"

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --with-openssl   \
                   --with-ca-path=/etc/ssl/certs || die
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake test
}

src_install() {
    emake DESTDIR="${D}" install

    find "${D}" -type f -name '*.la' -delete || die
    rm -rf ${S}/docs/examples/.deps || die
    find ${S}/docs \( -name Makefile\* -o -name \*.1 -o -name \*.3 -o -name CMakeLists.txt \) -delete || die
    dodoc -r ${S}/docs
}
