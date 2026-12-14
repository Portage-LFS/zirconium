EAPI=8

DESCRIPTION="The Less package contains a text file viewer."

HOMEPAGE="https://www.greenwoodsoftware.com/less/"

SRC_URI="https://www.greenwoodsoftware.com/less/less-${PV}.tar.gz"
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
    sys-libs/ncurses
    sys-libs/pcre2
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr --sysconfdir=/etc || die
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
