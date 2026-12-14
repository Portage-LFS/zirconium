EAPI=8

LICENSE=""

DESCRIPTION="Package contains the utilities for handling the ext2, ext3 and ext4 journaling file systems."

HOMEPAGE="http://e2fsprogs.sourceforge.net/"

SRC_URI="https://downloads.sourceforge.net/project/e2fsprogs/e2fsprogs/v${PV}/e2fsprogs-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="sys-apps/util-linux"

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    sys-apps/texinfo
    dev-util/pkgconf
    sys-devel/gettext
"

src_configure() {
    mkdir -p ${WORKDIR}/build
    cd ${WORKDIR}/build || die
    ${S}/configure --prefix=/usr       \
                   --sysconfdir=/etc   \
                   --enable-elf-shlibs \
                   --disable-libblkid  \
                   --disable-libuuid   \
                   --disable-uuidd     \
                   --disable-fsck
}

src_compile() {
    cd ${WORKDIR}/build || die
    emake
}

src_test() {
    cd ${WORKDIR}/build || die
    nonfatal emake -k check
}

src_install() {
    cd ${WORKDIR}/build || die
    emake DESTDIR="${D}" install
    rm -fv ${D}/usr/lib/{libcom_err,libe2p,libext2fs,libss}.a || die

    makeinfo -o "${WORKDIR}/build/doc/com_err.info" "${S}/lib/et/com_err.texinfo" || die
    doinfo "${WORKDIR}/build/doc/com_err.info"
}
