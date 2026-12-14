EAPI=8

LICENSE=""

DESCRIPTION="The Groff package contains programs for processing and formatting text and images."

HOMEPAGE="https://www.gnu.org/software/groff/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/groff/groff-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    sys-devel/gcc
    dev-lang/perl
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    export PAGE=A4
    ${S}/configure --prefix=/usr || die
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
