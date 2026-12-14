EAPI=8

LICENSE=""

DESCRIPTION="A program for controlling the generation of executables and other non-source files of a package from source files. "

HOMEPAGE="https://www.gnu.org/software/make/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/make/make-${PV}.tar.gz"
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
    ${S}/configure --prefix=/usr || die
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
