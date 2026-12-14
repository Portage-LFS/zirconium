EAPI=8

LICENSE=""

DESCRIPTION="Contains the basic utility programs needed by every operating system."

HOMEPAGE="https://www.gnu.org/software/coreutils/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/coreutils/coreutils-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

PATCHES=(
    "${FILESDIR}/coreutils-${PV}-i18n-1.patch"
)

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-apps/acl
    sys-apps/attr
    sys-libs/glibc
    dev-libs/gmp
    sys-libs/libcap
    dev-libs/openssl
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/gperf
    dev-lang/python
"

src_prepare() {
    default
    autoreconf -fv || die "autoreconf failed"
    automake -af || die "automake failed"
}

src_configure() {
    ${S}/configure --prefix=/usr \
                   --enable-no-install-program=kill,uptime
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake -k check
}

src_install() {
    emake DESTDIR="${D}" install

    # move chroot from bin to sbin
    dodir /usr/sbin
    mv "${D}"/usr/bin/chroot "${D}"/usr/sbin/chroot

    # move and fix chroot man page from man1 to man8
    dodir /usr/share/man/man8
    mv "${D}"/usr/share/man/man1/chroot.1 "${D}"/usr/share/man/man8/chroot.8
    sed -i 's/"1"/"8"/' "${D}"/usr/share/man/man8/chroot.8
}
