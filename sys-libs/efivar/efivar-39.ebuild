EAPI=8

LICENSE=""

DESCRIPTION="efivar package provides tools and libraries to manipulate EFI variables."

HOMEPAGE="https://github.com/rhboot/efivar"

SRC_URI="https://github.com/rhboot/efivar/archive/${PV}/efivar-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

PATCHES=(
    "${FILESDIR}/efivar-${PV}-upstream_fixes-1.patch"
)

SLOT="0"

KEYWORDS="amd64"

IUSE="uefi"
RESTRICT="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="dev-libs/popt"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    sys-libs/glibc
    dev-build/make
"

src_configure() { :; }

src_compile() {
    emake ENABLE_DOCS=0 PREFIX=/usr LIBDIR=/usr/lib
}

src_install() {
    emake DESTDIR="${D}" ENABLE_DOCS=0 PREFIX=/usr LIBDIR=/usr/lib install

    doman docs/efivar.1
    doman docs/*.3
}
