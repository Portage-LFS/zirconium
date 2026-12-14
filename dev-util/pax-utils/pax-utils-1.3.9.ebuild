EAPI=8

DESCRIPTION="ELF related utils for ELF 32/64 binaries"

HOMEPAGE="https://wiki.gentoo.org/wiki/Hardened/PaX_Utilities"

SRC_URI="https://dev.gentoo.org/~sam/distfiles/app-misc/pax-utils/pax-utils-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE=""
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/libcap
    dev-python/pyelftools
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-build/meson
    dev-build/ninja
"

src_configure() {
    meson setup build --prefix=/usr \
                      -D lddtree_implementation=sh \
                      -D tests=false \
                      -Duse_fuzzing=false || die
}

src_compile() {
    ninja -C build || die
}

src_install() {
    DESTDIR="${D}" ninja -C build install || die
}
