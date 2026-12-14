EAPI=8
LICENSE=""

# Short one-line description of this package.
DESCRIPTION="The Kbd package contains key-table files, console fonts, and keyboard utilities."

# Homepage, not used by Portage directly but handy for developer reference
HOMEPAGE="https://kbd-project.org/"

SRC_URI="https://www.kernel.org/pub/linux/utils/kbd/kbd-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

PATCHES=(
    "${FILESDIR}/kbd-${PV}-backspace-1.patch"
)

SLOT="0"

KEYWORDS="amd64"

IUSE="doc"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    app-arch/gzip
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    sed -i '/RESIZECONS_PROGS=/s/yes/no/' configure || die
    sed -i 's/resizecons.8 //' docs/man/man8/Makefile.in || die
    ${S}/configure --prefix=/usr \
                   --disable-tests \
                   --disable-vlock \
                   --disable-memcheck \
                   --disable-werror
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${D}" install

    if use doc; then
        docinto /usr/share/doc/kbd-${PV}
        dodoc -r docs/doc
    fi
}
