EAPI=8

LICENSE=""

DESCRIPTION="efibootmgr package provides tools and libraries to manipulate EFI variables."

HOMEPAGE="https://github.com/rhinstaller/efibootmgr"

SRC_URI="https://github.com/rhboot/efibootmgr/archive/${PV}/efibootmgr-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="uefi"
RESTRICT="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
	dev-libs/popt
	sys-libs/efivar
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
	${RDEPEND}
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
	sys-libs/glibc
	dev-build/make
	dev-util/pkgconf
"

src_configure() { :; }

src_compile() {
	sed -i 's/-Werror //' Make.defaults || die
	export EFIDIR=ZLFS
	export EFI_LOADER=grubx64.efi
	emake
}

src_install() {
	emake DESTDIR="${D}" install
}
