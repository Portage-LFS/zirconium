EAPI=8

LICENSE=""

DESCRIPTION="Public Key Infrastructure (PKI) is a method to validate the authenticity of uknown entity across untrusted networks."

HOMEPAGE="
    https://github.com/lfs-book/make-ca
    http://www.linuxfromscratch.org/
"

SRC_URI="https://github.com/lfs-book/make-ca/archive/v${PV}/${P}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="app-crypt/p11-kit"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    dev-build/make
"

src_configure() { :; }

src_compile() { :; }

src_install() {
    sed '/mktemp/s/-t //' -i make-ca || die
    emake DESTDIR="${D}" install
    keepdir /etc/ssl/local
    fperms 755 /etc/ssl/local
}

pkg_postinst() {
    einfo "Now create the certifications:"
    einfo "/usr/sbin/make-ca -g"
}
