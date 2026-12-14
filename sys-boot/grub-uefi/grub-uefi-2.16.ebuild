EAPI=8

LICENSE=""

DESCRIPTION="The GRUB package contains the GRand Unified Bootloader."

HOMEPAGE="https://www.gnu.org/software/grub/"

UNIFONT=unifont-18.0.01
MY_P="grub-${PV}"
SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/grub/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="uefi"

RESTRICT="strip test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    sys-boot/grub-bios
    media-libs/freetype
    sys-fs/lvm2
    sys-fs/fuse
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
    app-arch/xz
    sys-libs/ncurses
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-devel/flex
    sys-devel/bison
"

QA_EXECSTACK="usr/bin/grub-* usr/sbin/grub-* usr/lib/grub/*"
QA_PRESTRIPPED="usr/lib/grub/*"
QA_MULTILIB_PATHS="usr/lib/grub/*"
QA_WX_LOAD="usr/lib/grub/*"

src_prepare() {
    default
    cp "${FILESDIR}/${UNIFONT}.pcf" ${S}/unifont.pcf || die
    cp "${FILESDIR}/DejaVuSans.ttf" ${S}/DejaVuSans.ttf || die
}

src_configure() {
    unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
    echo depends bli part_gpt > ${S}/grub-core/extra_deps.lst || die "Can Not add extras"
    local econfargs=(
        --prefix=/usr
        --sysconfdir=/etc
        --disable-efiemu
        --disable-werror
        --with-platform=efi
        --target=x86_64
        --enable-grub-mkfont
        --enable-grub-themes
        --enable-grub-mount
    )
    if use uefi; then
        "${S}/configure" "${econfargs[@]}" || die "configure failure"
    else
        error "Missing USE Flag configuration"
        die
    fi
}

src_compile() {
    unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
    emake
}

src_install() {
    emake DESTDIR="${D}" -C grub-core install
    emake DESTDIR="${D}" install-starfieldDATA

    dobin grub-mount
    insinto /usr/share/grub
    doins ascii.h widthspec.h *.pf2

    dostrip -x /usr/lib/grub
}
