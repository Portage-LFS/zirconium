EAPI=8

LICENSE=""

DESCRIPTION="Programs are provided to search through all the files in a directory tree and to create, maintain, and search."

HOMEPAGE="https://www.gnu.org/software/findutils/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/findutils/findutils-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/glibc"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/gperf
    dev-lang/python
"

src_configure() {
    ${S}/configure --prefix=/usr --localstatedir=/var/lib/locate || die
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
