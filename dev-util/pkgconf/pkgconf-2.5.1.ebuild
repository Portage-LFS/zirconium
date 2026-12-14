EAPI=8

DESCRIPTION="A program which helps to configure compiler and linker flags for development libraries."

HOMEPAGE="https://github.com/pkgconf/pkgconf"

SRC_URI="https://distfiles.ariadne.space/pkgconf/pkgconf-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/pkgconf-${PV}
}

src_compile() {
    emake
}

src_install() {
    emake DESTDIR="${D}" install
    dosym pkgconf   /usr/bin/pkg-config
    dosym pkgconf.1 /usr/share/man/man1/pkg-config.1
}
