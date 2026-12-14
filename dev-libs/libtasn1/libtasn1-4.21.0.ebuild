EAPI=8

LICENSE=""

DESCRIPTION="a highly portable C library that encodes and decodes DER/BER data following an ASN.1 schema."

HOMEPAGE="https://www.gnu.org/software/libtasn1/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/libtasn1/libtasn1-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/glibc"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr --disable-static || die
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
