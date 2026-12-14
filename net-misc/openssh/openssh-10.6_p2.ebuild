EAPI=8

LICENSE=""

DESCRIPTION="Port of OpenBSD's free SSH release"

HOMEPAGE="https://www.openssh.com/"

inherit systemd

MY_P=${P/_}
SRC_URI="https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    dev-libs/openssl
    sys-libs/zlib
    sys-libs/libxcrypt
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-apps/shadow
    dev-libs/libedit
"

pkg_setup() {
    einfo "Creating User Groups"

    if ! getent group sshd >/dev/null; then
        elog "Created sshd group"
        groupadd -g 50 sshd || die
    fi

    if ! getent passwd sshd >/dev/null; then
        elog "Created sshd user"
        useradd -c 'sshd PrivSep' \
            -d /var/lib/sshd \
            -g sshd \
            -s /bin/false \
            -u 50 sshd || die
    fi
}

src_configure() {
    ${S}/configure --prefix=/usr \
                   --sysconfdir=/etc/ssh \
                   --with-libedit \
                   --with-privsep-path=/var/lib/sshd \
                   --with-default-path=/usr/bin \
                   --with-superuser-path=/usr/sbin:/usr/bin \
                   --with-pid-dir=/run || die
}

src_compile() {
    emake
}

src_test() {
    # one test 'key options' failes in chroot
    nonfatal emake -j1 tests
}

src_install() {
    emake DESTDIR="${D}" install

    fperms 600 /etc/ssh/sshd_config

    diropts -m 700
    keepdir /var/lib/sshd
    fowners root:sys /var/lib/sshd

    dobin contrib/ssh-copy-id
    doman contrib/ssh-copy-id.1

    dodoc ChangeLog CREDITS OVERVIEW README* TODO sshd_config
    systemd_dounit "${FILESDIR}"/sshd.socket
    systemd_dounit "${FILESDIR}"/sshd.service
    systemd_newunit "${FILESDIR}"/sshdat.service 'sshd@.service'
}
