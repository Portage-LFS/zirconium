EAPI=8

LICENSE=""

DESCRIPTION="Contains various utilities for use with the FAT family of file systems."

HOMEPAGE="https://github.com/dosfstools/dosfstools"

SRC_URI="https://github.com/dosfstools/dosfstools/releases/download/v${PV}/dosfstools-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-build/make
"

src_configure() {
    ${S}/configure --prefix=/usr \
                   --mandir=/usr/share/man \
                   --enable-compat-symlinks \
                   --docdir=/usr/share/doc/dosfstools-${PV} || die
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
