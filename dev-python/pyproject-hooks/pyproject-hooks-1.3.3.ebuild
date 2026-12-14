EAPI=8

DESCRIPTION="a low-level library for calling build-backends in pyproject.toml based projects."

HOMEPAGE="https://pypi.org/project/pyproject-hooks/"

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
BDEPEND="
    dev-lang/python
    dev-python/setuptools
    dev-python/wheel
"

src_configure() { :; }

src_compile() {
    HOME="${T}" pip3 wheel -w dist --no-cache-dir --no-build-isolation --no-deps $PWD
}

src_install() {
    HOME="${T}" pip3 install \
        --no-index \
        --no-user \
        --find-links dist \
        --root "${D}" \
        --prefix=/usr \
        pyproject_hooks || die

}
