EAPI=8
LICENSE=""

DESCRIPTION="Programs for producing shell scripts that can automatically configure source code."

HOMEPAGE="https://www.gnu.org/software/autoconf/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/autoconf/autoconf-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    app-shells/bash
    dev-lang/perl
    sys-devel/m4
    sys-apps/gawk
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr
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
