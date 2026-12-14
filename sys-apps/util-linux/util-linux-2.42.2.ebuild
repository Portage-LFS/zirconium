EAPI=8
LICENSE=""

DESCRIPTION="Package contains utilities for handling file systems, consoles, partitions, and messages."

HOMEPAGE="https://www.kernel.org/pub/linux/utils/util-linux/"

SRC_URI="https://www.kernel.org/pub/linux/utils/util-linux/v${PV:0:4}/util-linux-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-libs/zlib
    sys-libs/libcap
    sys-libs/ncurses
    sys-apps/file
    sys-libs/readline
    sys-apps/coreutils
    sys-process/procps
    sys-apps/shadow
    sys-apps/systemd
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    sys-devel/gettext
    dev-util/pkgconf
"

src_configure() {
    ${S}/configure --bindir=/usr/bin --libdir=/usr/lib \
            --runstatedir=/run --sbindir=/usr/sbin \
            --disable-chfn-chsh --disable-login \
            --disable-nologin --disable-su \
            --disable-setpriv --disable-runuser \
            --disable-pylibmount --disable-liblastlog2 \
            --disable-static --without-python \
            ADJTIME_PATH=/var/lib/hwclock/adjtime \
            --docdir=/usr/share/doc/util-linux-${PV}
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake -k check
}

src_install() {
    emake DESTDIR="${D}" install
}
