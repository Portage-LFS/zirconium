EAPI=8

LICENSE=""

DESCRIPTION="The Linux package contains the Linux kernel."

HOMEPAGE="https://www.kernel.org"

SRC_URI="https://cdn.kernel.org/pub/linux/kernel/v${PV:0:1}.x/linux-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="doc"

RESTRICT="strip binchecks"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    dev-lang/perl
    dev-build/make
    sys-devel/bc
    sys-devel/flex
    sys-libs/ncurses
    dev-libs/elfutils
    sys-devel/binutils
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/pkgconf
    dev-build/make
    dev-libs/openssl
"

export ARCH=x86

src_prepare() {
    default
    emake mrproper
    zcat /proc/config.gz > "${S}/.config" || die "failed to get config"
}

src_configure() {
    emake olddefconfig
}

src_compile() {
    emake
}

src_install() {
    local rel=$(make -s kernelrelease)
    [[ -n ${rel} ]] || die "no kernel release"

    insinto /boot
    newins "$(make -s image_name)" vmlinuz-${rel}
    newins System.map System.map-${rel}
    newins .config config-${rel}

    emake INSTALL_MOD_PATH="${ED}/usr" DEPMOD=true modules_install

    local src=/usr/src/linux-${PV}
    dodir /usr/src
    einfo ">>> Copying sources ..."
    cp -a --no-preserve=ownership "${S}" "${ED}${src}" || die

    if use doc ; then
        dodoc -r Documentation
    fi
    # keep the files the build system still reads
    find "${ED}${src}/Documentation" -type f \
        ! -name 'Kconfig*' ! -name 'Makefile' -delete || die

    # replaces the link to ${WORKDIR} made by modules_install
    dosym "../../../src/linux-${PV}" "/usr/lib/modules/${rel}/build"
}

pkg_postinst() {
    depmod -b "${EROOT}/usr" ${PV} || ewarn "depmod failed"
}
