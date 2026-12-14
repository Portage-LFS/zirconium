EAPI=8

DESCRIPTION="The Gettext package contains utilities for internationalization and localization."

HOMEPAGE="https://www.gnu.org/software/gettext/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/gettext/gettext-1.0.tar.xz"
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
    sys-apps/acl
    sys-apps/attr
    sys-libs/ncurses
    sys-libs/glibc
    sys-devel/gcc

"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr    \
                --disable-static \
                --docdir=/usr/share/doc/gettext-${PV}
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
    fperms 0755 /usr/lib/preloadable_libintl.so
}
