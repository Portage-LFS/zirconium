EAPI=8
DESCRIPTION="The Xz package contains programs for compressing and decompressing files."
HOMEPAGE="https://tukaani.org/xz"

SRC_URI="https://github.com//tukaani-project/xz/releases/download/v${PV}/xz-${PV}.tar.xz"
#S="${WORKDIR}/${P}"
LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
      econf --prefix=/usr \
            --enable-shared \
            --disable-static \
            --docdir=/usr/share/doc/xz-${PV}
}

src_compile() {
      emake
}

src_test() {
      emake check
}

src_install() {
      emake DESTDIR="${ED}" install
}
