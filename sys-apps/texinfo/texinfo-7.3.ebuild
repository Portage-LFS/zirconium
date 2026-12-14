EAPI=8

LICENSE=""

DESCRIPTION="The Texinfo package contains programs for reading, writing, and converting info pages."

HOMEPAGE="https://www.gnu.org/software/texinfo/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/texinfo/texinfo-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    app-arch/gzip
    sys-libs/ncurses
    dev-lang/perl
"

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
    emake DESTDIR="${D}" TEXMF=/usr/share/texmf install-tex
}
