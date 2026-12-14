EAPI=8

DESCRIPTION="The Glibc package contains the main C library"

HOMEPAGE="https://www.gnu.org/software/libc/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu//glibc/glibc-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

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
PATCHES=(
    "${FILESDIR}/${PN}-fhs-1.patch"
    "${FILESDIR}/${P}-upstream_fixes-1.patch"
)
src_configure() {
    mkdir -p "${WORKDIR}/build"
    cd "${WORKDIR}/build" || die

    "${S}"/configure --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --libdir=/usr/lib \
        --mandir=/usr/share/man \
        --infodir=/usr/share/info \
        --enable-kernel=5.4 \
        --enable-stack-protector=strong \
        --enable-bind-now \
        --enable-fortify-source \
        --disable-nscd \
        --disable-werror \
        libc_cv_rootsbindir=/usr/sbin \
        libc_cv_slibdir=/usr/lib \
        --with-pkgversion="Zirconium ${PV}" || die "configure failed"

}

src_compile() {
    emake -C "${WORKDIR}/build" || die
}

src_install() {
    sed '/test-installation/s@$(PERL)@echo not running@' \
        -i "${WORKDIR}/build/Makefile" || die

    emake -C "${WORKDIR}/build" install_root="${D}" install || die

    # locale data
    emake -C "${S}/localedata" objdir="${WORKDIR}/build" install_root="${D}" install-locales || die

    sed '/RTLDLIST=/s@/usr@@g' -i "${ED}/usr/bin/ldd" || die

    insinto /etc
    doins "${FILESDIR}/nsswitch.conf"
    doins "${FILESDIR}/ld.so.conf"
}
