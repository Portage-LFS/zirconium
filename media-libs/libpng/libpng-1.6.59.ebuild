EAPI=8

LICENSE=""

DESCRIPTION="The libpng package contains libraries used by other programs for reading and writing PNG files."

HOMEPAGE="https://www.libpng.org/"

IUSE="test apng"

SRC_URI="
    https://downloads.sourceforge.net/${PN}/${P}.tar.xz
    apng? ( https://downloads.sourceforge.net/sourceforge/${PN}-apng/${P}-apng.patch.gz )
"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-libs/zlib
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    app-arch/gzip
    sys-libs/glibc
    sys-devel/patch
"

src_prepare() {
    default
    if use apng; then
        eapply "${WORKDIR}"/${P}-apng.patch
    fi
}

src_configure() {
    ${S}/configure --prefix=/usr --disable-static || die
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake check
}

src_install() {
    emake DESTDIR="${D}" install
    find "${D}" \( -type f -o -type l \) -name '*.la' -delete || die

    dodoc README libpng-manual.txt
}
