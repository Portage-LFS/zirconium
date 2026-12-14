EAPI=8

LICENSE=""

DESCRIPTION="The libusb package contains a library used by some applications for USB device access."

HOMEPAGE="
    https://libusb.info/
    https://github.com/libusb/libusb
"

SRC_URI="https://github.com/${PN}/${PN}/releases/download/v${PV}/${P}.tar.bz2"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    sys-apps/systemd
"

src_configure() {
    ${S}/configure --prefix=/usr --disable-static || die
}

src_compile() {
    emake
}

src_test() { :; }

src_install() {
    emake DESTDIR="${D}" install
}
