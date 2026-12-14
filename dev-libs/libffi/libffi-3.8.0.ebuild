EAPI=8

LICENSE=""

DESCRIPTION="A portable, high level programming interface to various calling conventions."

HOMEPAGE="https://sourceware.org/libffi/"

SRC_URI="https://github.com/libffi/libffi/releases/download/v${PV}/libffi-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    test? ( dev-lang/dejagnu )
"

# Build-time dependencies that are executed during the emerge process, and
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --with-gcc-arch=native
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
