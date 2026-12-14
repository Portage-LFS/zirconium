EAPI=8

DESCRIPTION="The Gzip package contains programs for compressing and decompressing files."

HOMEPAGE="https://www.gnu.org/software/gzip/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/gzip/gzip-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    sys-apps/sed
    app-shells/bash
    sys-apps/coreutils
    sys-apps/less
    sys-apps/grep
    sys-apps/diffutils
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
}
