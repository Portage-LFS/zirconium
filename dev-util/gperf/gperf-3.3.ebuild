EAPI=8

DESCRIPTION="Gperf generates a perfect hash function from a key set."

# Homepage, not used by Portage directly but handy for developer reference
HOMEPAGE="https://www.gnu.org/software/gperf/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/gperf/gperf-${PV}.tar.gz"

SLOT="0"

KEYWORDS="amd64"
IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    sys-devel/gcc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr --docdir=/usr/share/doc/gperf-${PV} || die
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
