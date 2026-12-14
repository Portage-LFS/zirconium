EAPI=8

LICENSE=""

DESCRIPTION="The GRUB package contains the GRand Unified Bootloader."

HOMEPAGE="https://www.gnu.org/software/grub/"

MY_P="grub-${PV}"
SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/grub/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="biosboot"

RESTRICT="strip"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    app-arch/xz
    sys-libs/ncurses
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-devel/flex
    sys-devel/bison
"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

QA_EXECSTACK="usr/bin/grub-* usr/sbin/grub-* usr/lib/grub/*"
QA_PRESTRIPPED="usr/lib/grub/*"
QA_MULTILIB_PATHS="usr/lib/grub/*"
QA_WX_LOAD="usr/lib/grub/*"

src_configure() {
    unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
    echo depends bli part_gpt > ${S}/grub-core/extra_deps.lst || die "Can Not add extras"
    local econfargs=(
        --prefix=/usr
        --sysconfdir=/etc
        --disable-efiemu
        --disable-werror
    )

    if use biosboot; then
        "${S}/configure" "${econfargs[@]}" || die "configure failure"
    else
        eerror "missing grub platforms"
        die "add use flags to make.conf"
    fi
}

src_compile() {
    unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
    emake
}

src_install() {
    emake DESTDIR="${D}" install
    dostrip -x /usr/lib/grub
}
