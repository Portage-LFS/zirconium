EAPI=8

LICENSE=""

DESCRIPTION="The ability to create archives as well as perform various other kinds of archive manipulation."

HOMEPAGE="https://www.gnu.org/software/tar/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/tar/tar-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

PATCHES=(
    "${FILESDIR}/tar-${PV}-acl_fix-1.patch"
)

SLOT="0"

KEYWORDS="amd64"

IUSE="test doc"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-apps/acl
    sys-libs/glibc
    test? ( sys-apps/attr )
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr || die
}

src_compile() {
    emake
}

src_test() {
    # One test: capabilities: binary store/restore ,because lack of selinux
    nonfatal emake check
}

src_install() {
    emake DESTDIR="${D}" install

    if use doc; then
        emake -C doc DESTDIR="${D}" install-html docdir=/usr/share/doc/${PF}
    fi

    # necessary symlink cause portage looks for gtar
    dosym tar /usr/bin/gtar
}
