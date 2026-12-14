EAPI=8
DESCRIPTION="GNU generic library support script, to make use of shared libraries simpler with a consistent, portable interface."

HOMEPAGE="https://www.gnu.org/software/libtool/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/libtool/libtool-${PV}.tar.xz"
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
    sys-devel/gcc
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

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
    rm -f ${D}/usr/lib/libltdl.a
}
