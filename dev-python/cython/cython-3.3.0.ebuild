EAPI=8

DESCRIPTION="A Python to C compiler"

HOMEPAGE="
    https://cython.org/
    https://github.com/cython/cython/
    https://pypi.org/project/Cython/
"

SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# RESTRICT="strip"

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

# testsuite requires pytest
src_test() { :; }

src_install() {
    HOME="${T}" python3 -m installer dist/*.whl -d "${D}" || die
}
