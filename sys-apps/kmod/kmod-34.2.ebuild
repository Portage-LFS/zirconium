EAPI=8

LICENSE=""

DESCRIPTION="Contains libraries and utilities for loading kernel modules"

HOMEPAGE="https://github.com/kmod-project/kmod"

SRC_URI="https://www.kernel.org/pub/linux/utils/kernel/kmod/kmod-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="sys-libs/zlib"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    dev-build/meson
    dev-build/ninja
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    meson setup build \
            --prefix=/usr \
            --buildtype=release \
            -Dmanpages=false || die
}

src_compile() {
    ninja -C build || die
}

src_install() {
    DESTDIR="${D}" ninja -C build install
}
