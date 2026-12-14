EAPI=8

DESCRIPTION="The Shadow package contains programs for handling passwords in a secure way."

HOMEPAGE="https://github.com/shadow-maint/shadow/"

SRC_URI="https://github.com/shadow-maint/shadow/releases/download/${PV}/shadow-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/libxcrypt
    sys-apps/acl
    sys-libs/libcap
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_prepare() {
    default
    find man -name Makefile.in -exec sed -i 's/getspnam\.3 / /' {} \;
    find man -name Makefile.in -exec sed -i 's/passwd\.5 / /'   {} \;
    sed -e 's:#ENCRYPT_METHOD DES:ENCRYPT_METHOD YESCRYPT:' \
        -e 's:/var/spool/mail:/var/mail:' \
        -e '/PATH=/{s@/sbin:@@;s@/bin:@@}' \
        -i etc/login.defs
    touch /usr/bin/passwd
}

src_configure() {
    ${S}/configure --sysconfdir=/etc \
            --disable-static \
            --with-{b,yes}crypt \
            --without-libbsd \
            --disable-logind \
            --with-group-name-max-length=32
}

src_compile() {
    emake
}

src_test() { :; }

src_install() {
    emake DESTDIR="${D}" exec_prefix=/usr install
    emake -C man DESTDIR="${D}" install-man

}

pkg_postinst() {
    if [[ ${EUID} == 0 ]] ; then
        einfo "Inside chroot converting password and group files"
        pwconv
        grpconv
        mkdir -p /etc/default
        useradd -D --gid 999
        sed -i '/MAIL/s/yes/no/' /etc/default/useradd
    fi
    einfo "As per LFS instrucions set a root password: passwd root"
}
