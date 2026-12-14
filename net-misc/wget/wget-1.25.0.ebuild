EAPI=8

LICENSE=""

DESCRIPTION="A utility useful for non-interactive downloading of files from the Web."

HOMEPAGE="https://www.gnu.org/software/wget/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/wget/wget-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

RESTRICT="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-libs/zlib
    sys-libs/pcre2
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    net-dns/libidn2
    net-libs/libpsl
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    app-arch/gzip
    sys-apps/texinfo
    sys-devel/gettext
"

src_configure() {
    ${S}/configure --prefix=/usr --sysconfdir=/etc --with-ssl=openssl || die
}

src_compile() {
    emake
}

src_test() {
    # requires perl (HTTP-Daemon and IO-Socket-SSL)
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
