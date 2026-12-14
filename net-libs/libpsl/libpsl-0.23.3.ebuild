EAPI=8

LICENSE=""

DESCRIPTION="provides a library for accessing and resolving information from the Public Suffix List (PSL)."

HOMEPAGE="https://github.com/rockdaboot/libpsl"

SRC_URI="https://github.com/rockdaboot/libpsl/releases/download/${PV}/libpsl-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    dev-libs/libunistring
    net-dns/libidn2
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/pkgconf
    sys-devel/gettext
    dev-build/meson
    dev-build/ninja
    dev-lang/python
"

src_configure() {
    meson setup build --prefix=/usr \
                     --buildtype=release \
                     -D runtime=libidn2 \
                     -D builtin=true || die
}

src_compile() {
    ninja -C build || die
}

src_test() {
    ninja -C build test
}

src_install() {
    DESTDIR="${D}" ninja -C build install || die
}
