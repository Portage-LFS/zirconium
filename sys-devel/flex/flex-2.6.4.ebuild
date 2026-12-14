EAPI=8

DESCRIPTION="The Flex package contains a utility for generating programs that recognize patterns in text."

HOMEPAGE="https://github.com/westes/flex"

SRC_URI="https://github.com/westes/flex/releases/download/v${PV}/${P}.tar.gz"
# S="${WORKDIR}/${P}"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# RESTRICT="strip"
# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-devel/m4"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr    \
                   --disable-static \
                   --docdir=/usr/share/doc/flex-${PV} || die
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${ED}" install
    dosym flex   /usr/bin/lex
    dosym flex.1 /usr/share/man/man1/lex.1
}
