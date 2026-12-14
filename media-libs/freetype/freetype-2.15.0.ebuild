EAPI=8

LICENSE=""

DESCRIPTION="FreeType2 package contains a library which allows applications to properly render TrueType fonts."

HOMEPAGE="https://www.freetype.org/"

IUSE="doc"

SRC_URI="
    https://downloads.sourceforge.net/freetype/freetype-${PV}.tar.xz
    doc? ( https://downloads.sourceforge.net/freetype/${PN}-doc-${PV}.tar.xz )
"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

RESTRICT="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    media-libs/libpng
    app-arch/bzip2
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
    sys-libs/glibc
    sys-libs/zlib
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    sed -ri "s:.*(AUX_MODULES.*valid):\1:" modules.cfg || die
    sed -r "s:.*(#.*SUBPIXEL_RENDERING) .*:\1:" -i include/freetype/config/ftoption.h || die
    ${S}/configure --prefix=/usr \
                   --with-harfbuzz=dynamic  \
                   --enable-freetype-config \
                   --disable-static || die
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${D}" install

    if use doc; then
        rm docs/freetype-config.1 || die
        rm docs/reference/sitemap.xml.gz || die
        docinto html
        dodoc -r docs/*
    fi
    find "${D}" -type f -name '*.la' -delete || die
}
