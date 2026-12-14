EAPI=8

DESCRIPTION="The Inetutils package contains programs for basic networking."

HOMEPAGE="https://www.gnu.org/software/inetutils/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/inetutils/inetutils-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    sys-libs/libcap
    sys-libs/libxcrypt
    sys-libs/ncurses
    sys-libs/readline
"

# Build-time dependencies that are executed during the emerge process, and
BDEPEND=""

src_configure() {
    sed -i 's/def HAVE_TERMCAP_TGETENT/ 1/' telnet/telnet.c || die
    ${S}/configure --prefix=/usr \
            --bindir=/usr/bin \
            --localstatedir=/var \
            --disable-logger \
            --disable-whois \
            --disable-rcp \
            --disable-rexec \
            --disable-rlogin \
            --disable-rsh \
            --disable-servers || die
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
    dodir /usr/sbin
    mv "${D}"/usr/bin/ifconfig "${D}"/usr/sbin/ifconfig
}
