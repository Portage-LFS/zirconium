EAPI=8

DESCRIPTION="The GNU compiler collection which includes the C and C++ compilers."

HOMEPAGE="https://gcc.gnu.org/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/gcc/gcc-${PV}/gcc-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    dev-libs/gmp
    dev-libs/mpfr
    dev-libs/mpc
    sys-libs/zlib
    app-arch/zstd
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="sys-apps/gawk"

src_configure() {
    sed -e '/m64=/s/lib64/lib/' -i.orig gcc/config/i386/t-linux64
    mkdir -v ${WORKDIR}/build
    cd ${WORKDIR}/build || die
    ${S}/configure --prefix=/usr LD=ld \
                    --enable-languages=c,c++ \
                    --enable-default-pie \
                    --enable-default-ssp \
                    --enable-host-pie \
                    --disable-multilib \
                    --disable-bootstrap \
                    --disable-fixincludes \
                    --with-pkgversion="Zirconium ${PV}" \
                    --with-system-zlib || die "configure failed"
}

src_compile() {
    cd ${WORKDIR}/build || die
    emake
}

src_test() {
    cd ${WORKDIR}/build || die
    ulimit -s -H unlimited;
    sed -e '/cpython/d' -i "${S}"/gcc/testsuite/gcc.dg/plugin/plugin.exp || die
    nonfatal emake -k check

    local line
    while read -r line; do
        elog "${line}"
    done < <("${S}"/contrib/test_summary | grep -A7 Summ)
}

src_install() {
    cd ${WORKDIR}/build || die
    emake DESTDIR="${D}" install

    dosym /usr/bin/cpp /usr/lib/cpp
    dosym gcc.1 /usr/share/man/man1/cc.1
    dosym ../../libexec/gcc/$(gcc -dumpmachine)/${PV}/liblto_plugin.so /usr/lib/bfd-plugins/liblto_plugin.so
    dodir /usr/share/gdb/auto-load/usr/lib
    mv "${D}"/usr/lib/*gdb.py "${D}"/usr/share/gdb/auto-load/usr/lib/
}
