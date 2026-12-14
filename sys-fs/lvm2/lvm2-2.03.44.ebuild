EAPI=8

LICENSE=""

inherit systemd

DESCRIPTION="User-land utilities for LVM2 (device-mapper) software"

HOMEPAGE="https://sourceware.org/lvm2/"

MY_P="${PN^^}.${PV}"
SRC_URI="https://sourceware.org/ftp/lvm2/${MY_P}.tgz"
S="${WORKDIR}/${MY_P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    dev-libs/libaio
    sys-apps/util-linux
    sys-libs/readline
    sys-apps/systemd
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    dev-build/make
    dev-build/autoconf
    dev-util/pkgconf
"

src_configure() {
	${S}/configure --prefix=/usr        \
	               --enable-cmdlib      \
	               --enable-pkgconfig   \
	               --enable-udev_sync   \
	               --enable-dmeventd    \
	               --with-thin-check=   \
	               --with-thin-dump=    \
	               --with-thin-repair=  \
	               --with-thin-restore= \
	               --with-cache-check=  \
	               --with-cache-dump=   \
                   --with-cache-repair= \
                   --with-cache-restore= \
                   --with-systemd \
	               --with-systemdsystemunitdir="$(systemd_get_systemunitdir)" || die
}

src_compile() {
	emake V=1
}

src_test() {
	einfo "Tests other than unit tests are disabled because of device-node"
	einfo "mucking, run tests, compile the package and see ${S}/tests"

	# run only unit tests
	emake V=1 -C "${S}"/test -j1 run-unit-test
}

src_install() {
	emake DESTDIR="${D}" install
	emake DESTDIR="${D}" install_systemd_units
}
