EAPI=8

DESCRIPTION="Expect is a tool for automating interactive applications such as telnet, ftp, passwd, fsck, rlogin, tip, etc."

HOMEPAGE="https://core.tcl.tk/expect/"
MY_P="${PN}${PV}"

SRC_URI="https://prdownloads.sourceforge.net/expect/${MY_P}.tar.gz"

SPARENT="${WORKDIR}/${MY_P}"
S="${SPARENT}"

QA_FLAGS_IGNORED="usr/lib/expect${PV}/libexpect${PV}.so"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="dev-lang/tcl"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

PATCHES=(
    "${FILESDIR}/expect-5.45.4-gcc15-1.patch"
)

src_configure() {
    ${S}/configure --disable-rpath \
          --with-tcl=/usr/lib \
          --with-tclinclude=/usr/include
}

src_compile() {
    emake
}

src_test() {
    emake test
}

src_install() {
    emake DESTDIR="${D}" install
    dosym expect${PV}/libexpect${PV}.so /usr/lib/libexpect${PV}.so
}
