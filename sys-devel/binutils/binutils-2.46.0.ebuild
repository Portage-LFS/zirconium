EAPI=8

DESCRIPTION="The Binutils package contains a linker, an assembler, and other tools for handling object files."

HOMEPAGE="https://www.gnu.org/software/binutils/"

SRC_URI="https://sourceware.org/pub/binutils/releases/binutils-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/zlib
    app-arch/zstd
    test? ( dev-lang/dejagnu )
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    mkdir -p "${WORKDIR}/build"
    cd "${WORKDIR}/build" || die
    ${S}/configure --prefix=/usr \
          --sysconfdir=/etc \
          --enable-ld=default \
          --enable-plugins \
          --enable-shared \
          --disable-werror \
          --enable-64-bit-bfd \
          --enable-new-dtags \
          --with-system-zlib \
          --with-pkgversion="Zirconium ${PV}" \
          --enable-default-hash-style=gnu
}

src_compile() {
    cd "${WORKDIR}/build" || die
	emake tooldir=/usr
}

src_test() {
    cd "${WORKDIR}/build" || die
    nonfatal emake -k check
}

src_install() {
    cd "${WORKDIR}/build" || die
    emake DESTDIR="${D}" tooldir=/usr install
    rm -fv ${ED}/usr/lib/lib{bfd,ctf,ctf-nobfd,gprofng,opcodes,sframe}.a || die
    rm -fr ${ED}/usr/share/doc/gprofng || die

    # known failure: gprofng/gprofng.log:FAIL: tmpdir/gp-gmon
    if use test; then
        grep '^FAIL:' $(find "${WORKDIR}/build" -name '*.log')
    fi

}
