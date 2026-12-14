EAPI=8

DESCRIPTION="The Psmisc package contains programs for displaying information about running processes."

HOMEPAGE="https://gitlab.com/psmisc/psmisc"

SRC_URI="https://sourceforge.net/projects/psmisc/files/psmisc/psmisc-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/ncurses"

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
}
