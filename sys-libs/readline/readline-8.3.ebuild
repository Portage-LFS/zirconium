EAPI=8
LICENSE=""

DESCRIPTION="The Readline package is a set of libraries that offer command-line editing and history capabilities."

HOMEPAGE="https://tiswww.case.edu/php/chet/readline/rltop.html"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/readline/readline-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

PATCHES=(
    ${FILESDIR}/${P}-security_fixes.patch
)

SLOT="0"
KEYWORDS="amd64"
IUSE=""
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --disable-static \
                   --enable-shared \
                   --with-curses \
                   --docdir=/usr/share/doc/readline-${PV}
}

src_compile() {
    emake SHLIB_LIBS="-lncursesw"
}

src_install() {
    emake DESTDIR="${ED}" install
    docinto /usr/share/doc/readline-${PV}
    dodoc doc/*.{ps,pdf,html,dvi}
}
