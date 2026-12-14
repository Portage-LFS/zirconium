EAPI=8

DESCRIPTION="Is the distribution-building parts of Flit (a packaging tool for simple Python modules)."

HOMEPAGE="https://pypi.org/project/flit-core/"

LICENSE=""

MY_PN="${PN//-/_}"
MY_P="${MY_PN}-${PV}"

SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process, and
BDEPEND="dev-lang/python"

src_configure() { :; }

src_compile() {
    python3 -m flit_core.wheel || die
}

src_install() {
    python3 bootstrap_install.py dist/flit_core-*.whl --install-root "${D}" || die
}
