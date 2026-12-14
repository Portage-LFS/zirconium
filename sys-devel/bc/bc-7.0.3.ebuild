EAPI=8

DESCRIPTION="The Bc package contains an arbitrary precision numeric processing language."

HOMEPAGE="https://github.com/gavinhoward"

SRC_URI="https://github.com/gavinhoward/bc/releases/download/${PV}/bc-${PV}.tar.xz"
#S="${WORKDIR}/${P}"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# RESTRICT="strip"
# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    CC='gcc -std=c99' \
    ${S}/configure --prefix=/usr -G -O3 -r || die
}

src_compile() {
    emake || die
}

src_test() {
    emake test
}

src_install() {
    emake DESTDIR="${D}" install
}
