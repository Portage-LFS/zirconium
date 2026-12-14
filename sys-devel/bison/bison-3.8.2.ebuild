EAPI=8

DESCRIPTION="The Bison package contains a parser generator."

HOMEPAGE="https://www.gnu.org/software/bison/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/bison/bison-3.8.2.tar.xz"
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
    sys-libs/glibc
    sys-devel/gettext
    sys-devel/m4
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --docdir=/usr/share/doc/bison-${PV}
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
