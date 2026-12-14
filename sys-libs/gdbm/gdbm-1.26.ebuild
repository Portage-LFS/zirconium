EAPI=8
DESCRIPTION="The GNU Database Manager is a library of database functions that uses extensible hashing and works like the standard UNIX dbm."

HOMEPAGE="https://www.gnu.org/software/gdbm/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/gdbm/gdbm-${PV}.tar.gz"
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
    sys-libs/readline
    sys-libs/glibc
    app-shells/bash
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --enable-libgdbm-compat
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
