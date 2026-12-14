EAPI=8

DESCRIPTION="Zstandard is a real-time compression algorithm, providing high compression ratios, with a wide range of compression"

HOMEPAGE="https://facebook.github.io/zstd/"

SRC_URI="https://github.com/facebook/zstd/releases/download/v${PV}/zstd-${PV}.tar.gz"

LICENSE=""

SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/zlib"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() { :; }

src_compile() {
    emake prefix=/usr || die
}

src_test() {
    emake check || die
}

src_install() {
    emake DESTDIR="${ED}" prefix=/usr install || die
    rm ${ED}/usr/lib/libzstd.a
}
