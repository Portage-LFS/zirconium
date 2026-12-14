EAPI=8

LICENSE=""

DESCRIPTION="The Libxcrypt package contains a modern library for one-way hashing of passwords."

HOMEPAGE="https://github.com/besser82/libxcrypt/"

SRC_URI="https://github.com/besser82/libxcrypt/releases/download/v${PV}/libxcrypt-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    sed -i '/strchr/s/const//' lib/crypt-{sm3,gost}-yescrypt.c || die
    ${S}/configure --prefix=/usr \
            --disable-static \
            --enable-hashes=strong,glibc \
            --enable-obsolete-api=no \
            --disable-failure-tokens
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
