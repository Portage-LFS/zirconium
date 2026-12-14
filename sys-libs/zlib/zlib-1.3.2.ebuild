EAPI=8

DESCRIPTION="The Zlib package contains compression and decompression routines used by some programs."

HOMEPAGE="https://zlib.net/"

SRC_URI="https://zlib.net/fossils/zlib-${PV}.tar.gz"
#S="${WORKDIR}/${P}"
LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE=""
#RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr
}

src_compile() {
	emake -j1
}

src_install() {
    emake -j1 DESTDIR="${D}" install
    rm "${ED}"/usr/lib/libz.a
}
