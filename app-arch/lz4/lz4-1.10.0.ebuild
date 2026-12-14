EAPI=8

DESCRIPTION="Lz4 is a lossless compression algorithm, providing compression speed greater than 500 MB/s per core"

HOMEPAGE="https://lz4.org/"

SRC_URI="https://github.com/lz4/lz4/releases/download/v${PV}/lz4-${PV}.tar.gz"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

#RESTRICT="strip"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_compile() {
      emake PREFIX=/usr || die
}

src_test() {
      emake -j1 check
}

src_install() {
      emake DESTDIR="${ED}" PREFIX=/usr install || die
}
