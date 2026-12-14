EAPI=8
LICENSE=""

DESCRIPTION="The popt package contains the popt libraries which are used by some programs to parse command-line options."

HOMEPAGE="https://github.com/rpm-software-management/popt"

SRC_URI="https://ftp.osuosl.org/pub/rpm/popt/releases/popt-1.x/popt-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-devel/gettext
"

src_configure() {
    ${S}/configure --prefix=/usr --disable-static || die
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
    find "${D}" -type f -name "*.la" -delete || die
}
