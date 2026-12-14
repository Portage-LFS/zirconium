EAPI=8

LICENSE=""

DESCRIPTION="Provides an easy to use and platform independent interface to the Linux kernel's syscall filtering mechanism."

SRC_URI="https://github.com/seccomp/libseccomp/releases/download/v${PV}/libseccomp-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="python"
# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/gperf
    python? ( dev-python/cython )
"

src_configure() {
    ${S}/configure --prefix=/usr --disable-static
}

src_compile() {
    emake
    if use python; then
        cd ${S}/src/python || die
        sed -i 's|"../.libs/libseccomp.a"|"../.libs/libseccomp.so"|' setup.py || die
        HOME="${T}" VERSION_RELEASE="${PV}" CPPFLAGS="$CPPFLAGS -I${S}/include" python3 -m build -wn --skip-dependency-check || die
    fi
}

src_install() {
    emake DESTDIR="${D}" install
    if use python; then
        cd ${S}/src/python || die
        HOME="${T}" VERSION_RELEASE="${PV}" python3 -m installer dist/*.whl -d "${D}" || die
    fi
}
