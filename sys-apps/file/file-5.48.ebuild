EAPI=8

DESCRIPTION="The File package contains a utility for determining the type of a given file or files."

HOMEPAGE="https://www.darwinsys.com/file/"

SRC_URI="https://astron.com/pub/file/file-${PV}.tar.gz"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${ED}" install
}
