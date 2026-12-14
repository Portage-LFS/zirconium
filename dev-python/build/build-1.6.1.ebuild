EAPI=8

DESCRIPTION="a Python build frontend implementing the PEP-517 resolution."

HOMEPAGE="https://pypi.org/project/build/"

LICENSE=""

SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/build-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="dev-python/pyproject-hooks"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process, and
BDEPEND="
    dev-lang/python
    dev-python/flit-core
    dev-python/setuptools
    dev-python/wheel
"

src_configure() { :; }

src_compile() {
    HOME="${T}" pip3 wheel -w dist --no-cache-dir --no-build-isolation --no-deps $PWD || die
}

# testsuite requires additional pytest modules
src_test() { :; }

src_install() {
    HOME="${T}" pip3 install   \
                    --no-index \
                    --no-user  \
                    --find-links dist \
                    --root "${D}" \
                    --prefix=/usr \
                    build || die
}
