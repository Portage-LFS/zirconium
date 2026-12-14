EAPI=8

LICENSE=""

DESCRIPTION="Prints out location of specified executables that are in your path"

HOMEPAGE="https://carlowood.github.io/which/"

# SRC_URI="https://ftpmirror.gnu.org/${PN}/${P}.tar.xz"
SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/which/which-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    app-shells/bash
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${D}" install
}
