EAPI=8
LICENSE=""

DESCRIPTION="The pcre2 package contains a new generation of the Perl Compatible Regular Expression libraries."

HOMEPAGE="https://github.com/PCRE2Project/pcre2/"

SRC_URI="https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${PV}/pcre2-${PV}.tar.bz2"
# S="${WORKDIR}/${P}"

SLOT="0"
KEYWORDS="amd64"
IUSE=""
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/zlib
    app-arch/bzip2
    sys-libs/readline
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
        --disable-static \
        --enable-jit \
        --enable-unicode \
        --enable-pcre2-16 \
        --enable-pcre2-32 \
        --enable-pcre2grep-libz \
        --enable-pcre2grep-libbz2 \
        --enable-pcre2test-libreadline \
        --docdir=/usr/share/doc/pcre2-${PV} || die
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${ED}" install
}
