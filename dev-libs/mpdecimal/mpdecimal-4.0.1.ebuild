EAPI=8

DESCRIPTION="Correctly-rounded arbitrary precision decimal floating point arithmetic"

HOMEPAGE="https://www.bytereef.org/mpdecimal/"

SRC_URI="https://www.bytereef.org/software/mpdecimal/releases/mpdecimal-${PV}.tar.gz"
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
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --docdir=/usr/share/doc/mpdecimal-${PV}
}

src_compile() {
    emake
}

src_test() {
    emake check_local
}

src_install() {
    emake DESTDIR="${D}" install
}
