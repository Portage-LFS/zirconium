EAPI=8
DESCRIPTION="The Sed package contains a stream editor."

HOMEPAGE="https://www.gnu.org/software/sed/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/sed/sed-${PV}.tar.xz "
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    sys-apps/acl
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr
}

src_compile() {
    emake
    emake html
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install

    docinto /usr/share/doc/${PF}
    dodoc doc/sed.html
}
