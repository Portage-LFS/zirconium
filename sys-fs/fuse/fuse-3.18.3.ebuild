EAPI=8

LICENSE=""

DESCRIPTION="An interface for filesystems implemented in userspace."

HOMEPAGE="https://github.com/libfuse/libfuse"

SRC_URI="https://github.com/libfuse/libfuse/releases/download/fuse-${PV}/fuse-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="!test"
RESTRICT="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-apps/systemd
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-build/meson
    dev-build/ninja
    dev-util/pkgconf
"

src_configure() {
	sed -i '/^udev/,$ s/^/#/' util/meson.build || die
	meson setup build --prefix=/usr --buildtype=release || die
}

src_compile() {
	ninja -C build || die
}

src_install() {
	DESTDIR="${D}" ninja -C build install || die
	insopts u+s /usr/bin/fusermount3
}
