EAPI=8

DESCRIPTION="MarkupSafe is a Python module that implements an XML/HTML/XHTML Markupsafe string."

HOMEPAGE="https://pypi.org/project/markupsafe/"

LICENSE=""

SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process, and
BDEPEND="
    dev-lang/python
    dev-python/build
    dev-python/installer
"

src_configure() { :; }

src_compile() {
    HOME="${T}" python3 -m build -wn --skip-dependency-check || die
}

src_test() { :; }

src_install() {
    HOME="${T}" python3 -m installer dist/*.whl -d "${D}" || die
}
