EAPI=8
LICENSE=""

DESCRIPTION="The Ncurses package contains libraries for terminal-independent handling of character screens."

HOMEPAGE="https://www.gnu.org/software/ncurses/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/ncurses/ncurses-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"
KEYWORDS="amd64"
IUSE=""
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-devel/gcc
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --with-shared \
                   --with-cxx-shared \
                   --without-debug \
                   --without-normal \
                   --enable-widec \
                   --enable-pc-files \
                   --mandir=/usr/share/man \
                   --disable-root-access \
                   --disable-root-environ \
                   --disable-setuid-environ \
                   --with-pkg-config-libdir=/usr/lib/pkgconfig || die
}

src_compile() {
    emake
}

src_test() { :; }

src_install() {
    emake DESTDIR="${D}" install
    sed -e 's/^#if.*XOPEN.*$/#if 1/' -i ${D}/usr/include/curses.h || die

    for lib in ncurses form panel menu; do
        dosym lib${lib}w.so /usr/lib/lib${lib}.so
        dosym ${lib}w.pc /usr/lib/pkgconfig/${lib}.pc
    done
    dosym libncursesw.so /usr/lib/libcurses.so

    docinto /usr/share/doc/ncurses-${PV}
    dodoc -r doc
}
