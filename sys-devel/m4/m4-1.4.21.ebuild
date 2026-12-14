EAPI=8

DESCRIPTION="The M4 package contains a macro processor."

HOMEPAGE="https://www.gnu.org/software/m4/"

SRC_URI="https://ftpmirror.gnu.org/${PN}/${P}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE=""
# RESTRICT="strip"
# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr || die
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${ED}" install
}
