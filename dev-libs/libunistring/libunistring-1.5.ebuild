EAPI=8

LICENSE=""

DESCRIPTION="Library for manipulating Unicode strings and C strings"

HOMEPAGE="https://www.gnu.org/software/libunistring/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/libunistring/libunistring-${PV}.tar.xz"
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
    ${S}/configure --prefix=/usr --disable-static \
                   --docdir=/usr/share/doc/libunistring-${PV} || die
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
