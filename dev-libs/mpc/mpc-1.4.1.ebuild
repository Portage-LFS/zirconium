EAPI=8
ABI=64
DESCRIPTION="The MPC package contains a library for the arithmetic of complex numbers with arbitrarily high precision and correct rounding of the result."

HOMEPAGE="https://www.multiprecision.org/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/mpc/mpc-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

DEPEND="
    dev-libs/gmp
    dev-libs/mpfr
"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    test? ( dev-lang/dejagnu )
"

src_configure() {
    ${S}/configure --prefix=/usr \
            --disable-static \
            --docdir=/usr/share/doc/mpc-${PV}
}

src_compile() {
    emake
    emake html
}

src_test() {
    emake check 2>&1 | tee "${T}/${P}-check-log"
    if [[ -f "${T}/${P}-check-log" ]]; then
        elog "Test summary:"
        elog "PASS: $(awk '/# PASS:/{total+=$3} END{print total}' "${T}/${P}-check-log")"
    fi
}

src_install() {
    emake DESTDIR="${D}" install
    emake DESTDIR="${D}" install-html
}
