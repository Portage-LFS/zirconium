EAPI=8

DESCRIPTION="a Python build frontend implementing the PEP-517 resolution."

HOMEPAGE="https://pypi.org/project/build/"

LICENSE=""

SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/installer-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process, and
BDEPEND="
    dev-lang/python
    dev-python/build
"

src_configure() { :; }

src_compile() {
    HOME="${T}" python3 -m build -wn --skip-dependency-check || die
}

# testsuite requires additional pytest modules
src_test() { :; }

src_install() {
    local whl=( dist/installer-*-py3-none-any.whl )
    HOME="${T}" PYTHONPATH="${whl[0]}" \
    python3 -m installer "${whl[0]}" -d "${D}" || die
}
