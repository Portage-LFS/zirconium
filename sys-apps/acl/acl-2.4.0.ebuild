EAPI=8

DESCRIPTION="The Acl package contains utilities to administer Access Control Lists for files and directories."

HOMEPAGE="https://savannah.nongnu.org/projects/acl"

SRC_URI="https://download.savannah.gnu.org/releases/acl/acl-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
            --disable-static \
            --docdir=/usr/share/doc/acl-${PV}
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
