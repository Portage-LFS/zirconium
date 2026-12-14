EAPI=8

DESCRIPTION="The Automake package contains programs for generating Makefiles for use with Autoconf."

HOMEPAGE="https://www.gnu.org/software/automake/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/automake/automake-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    app-shells/bash
    dev-lang/perl
    dev-build/autoconf
    sys-devel/gettext
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --docdir=/usr/share/doc/automake-${PV} || die
}

src_compile() {
    emake
}

src_test() {
    nonfatal emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
