EAPI=8
LICENSE=""

DESCRIPTION="The Man-DB package contains programs for finding and viewing man pages."

HOMEPAGE="https://www.nongnu.org/man-db/"

SRC_URI="https://download.savannah.gnu.org/releases/man-db/man-db-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-libs/zlib
    sys-libs/libseccomp
    sys-libs/gdbm
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    app-arch/xz
    dev-util/pkgconf
    sys-devel/gettext
    dev-util/intltool
"

src_configure() {
    ${S}/configure --prefix=/usr \
                   --sysconfdir=/etc \
                   --disable-setuid \
                   --enable-cache-owner=bin \
                   --with-browser=/usr/bin/lynx \
                   --with-vgrind=/usr/bin/vgrind \
                   --with-grap=/usr/bin/grap \
                   --docdir=/usr/share/doc/man-db-${PV} || die
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
