EAPI=8

DESCRIPTION="The Intltool is an internationalization tool used for extracting translatable strings from source files."

HOMEPAGE="https://freedesktop.org/wiki/Software/intltool"

SRC_URI="https://launchpad.net/intltool/trunk/${PV}/+download/intltool-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="dev-perl/XML-Parser"

src_configure() {
    sed -i 's:\\\${:\\\$\\{:' intltool-update.in || die
    ${S}/configure --prefix=/usr || die
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install

    docinto /usr/share/doc/intltool-${PV}
    dodoc doc/I18N-HOWTO
}
