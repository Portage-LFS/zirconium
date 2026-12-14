EAPI=8

DESCRIPTION="BSD replacement for libreadline"

HOMEPAGE="https://thrysoee.dk/editline/"

MY_P=${P/./-}
SRC_URI="https://thrysoee.dk/editline/${MY_P}.tar.gz"
S=${WORKDIR}/${MY_P}

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE=""

DEPEND="
    sys-libs/ncurses
"
RDEPEND="${DEPEND}"

BDEPEND="
    sys-libs/glibc
"

QA_PKGCONFIG_VERSION=$(ver_cut 2-3)

src_configure() {
    ${S}/configure --prefix=/usr --enable-fast-install --disable-static || die
}

src_compile() {
    emake
}

src_test() { :; }

src_install() {
    emake DESTDIR=${D} install
    find "${D}" -name '*.la' -delete || die
}
