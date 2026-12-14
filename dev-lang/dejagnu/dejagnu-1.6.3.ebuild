EAPI=8

DESCRIPTION="The DejaGnu package contains a framework for running test suites on GNU tools."
HOMEPAGE="https://www.gnu.org/software/dejagnu/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/dejagnu/dejagnu-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    dev-lang/tcl
    dev-lang/expect
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    mkdir -p "${WORKDIR}/build"
    cd "${WORKDIR}/build" || die
    ${S}/configure --prefix=/usr || die
}

src_compile() {
    cd "${WORKDIR}/build" || die
    emake
    makeinfo --html --no-split -o doc/dejagnu.html ${S}/doc/dejagnu.texi || die
    makeinfo --plaintext       -o doc/dejagnu.txt  ${S}/doc/dejagnu.texi || die
}

src_test() {
    cd "${WORKDIR}/build" || die
    emake check
}

src_install() {
    cd "${WORKDIR}/build" || die
    emake DESTDIR="${ED}" install
    insinto /usr/share/doc/${PF}
    doins doc/dejagnu.html doc/dejagnu.txt
}
