EAPI=8
LICENSE=""

DESCRIPTION="An interpreted, interactive, object-oriented programming language"

HOMEPAGE="https://www.python.org/"

SLOT="0"
KEYWORDS="amd64"
IUSE="test doc"

MY_P="Python-${PV}"
SRC_URI="
    https://www.python.org/ftp/python/${PV}/${MY_P}.tar.xz
    doc? ( https://www.python.org/ftp/python/doc/${PV}/python-${PV}-docs-html.tar.bz2 )
"
S="${WORKDIR}/${MY_P}"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    app-arch/bzip2
    app-arch/xz
    app-arch/zstd
    sys-libs/zlib
    dev-libs/expat
    dev-libs/libffi
    sys-libs/ncurses
    sys-libs/readline
    dev-db/sqlite
    dev-libs/openssl
"

# Build-time dependencies that are executed during the emerge process, and
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --enable-shared \
                   --with-system-expat \
                   --with-system-libmpdec \
                   --enable-optimizations \
                   --without-static-libpython
}

src_compile() {
    emake PROFILE_TASK="-m test --pgo --ignore 'test.test_time.TestPytime.test_localtime_timezone'"
}

src_test() {
    if [[ ${EUID} == 0 ]] ; then
        ewarn "Test fails with a sandbox error - if run as root. Skipping tests..."
        return 0
    fi
    emake test TESTOPTS="--timeout 120"
}

src_install() {
    emake DESTDIR="${D}" TEST_MODULES=no install

    insinto /etc
    doins "${FILESDIR}"/pip.conf
    if use doc; then
        docinto html
        dodoc -r "${WORKDIR}/python-${PV}-docs-html"/*
        docompress -x /usr/share/doc/${PF}/html
    fi
}
