EAPI=8

DESCRIPTION="The Tcl package contains the Tool Command Language, a robust general-purpose scripting language."

HOMEPAGE="https://tcl.sourceforge.net/"
IUSE="doc test"
MY_P="${PN}${PV}"

SRC_URI="
    https://downloads.sourceforge.net/tcl/${MY_P}-src.tar.gz
    doc? ( https://downloads.sourceforge.net/tcl/${MY_P}-html.tar.gz )
"

PATCHES=(
    "${FILESDIR}/tcl-${PV}-conf.patch"
)

SPARENT="${WORKDIR}/${MY_P}"
S="${SPARENT}"/unix

LICENSE=""
SLOT="0"
KEYWORDS="amd64"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/zlib"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_prepare() {
    pushd "${SPARENT}" &>/dev/null || die
    default
    popd &>/dev/null || die

    mv configure.{in,ac} || die
    autoconf
}

src_configure() {
    ${S}/configure --prefix=/usr    \
            --mandir=/usr/share/man \
            --disable-rpath
}

src_compile() {
    emake
    sed -e "s|${SPARENT}/unix|/usr/lib|" -e "s|${SPARENT}|/usr/include|" -i tclConfig.sh

    local tdbcver=tdbc1.1.13
    sed -e "s|${SPARENT}/unix/pkgs/${tdbcver}|/usr/lib/${tdbcver}|" \
        -e "s|${SPARENT}/pkgs/${tdbcver}/generic|/usr/include|" \
        -e "s|${SPARENT}/pkgs/${tdbcver}/library|/usr/lib/tcl8.6|" \
        -e "s|${SPARENT}/pkgs/${tdbcver}|/usr/include|" -i pkgs/${tdbcver}/tdbcConfig.sh

    local itclver=itcl4.3.7
    sed -e "s|${SPARENT}/unix/pkgs/${itclver}|/usr/lib/${itclver}|" \
        -e "s|${SPARENT}/pkgs/${itclver}/generic|/usr/include|" \
        -e "s|${SPARENT}/pkgs/${itclver}|/usr/include|" -i pkgs/${itclver}/itclConfig.sh
}

src_test() {
    LC_ALL=C.UTF-8 emake test
}

src_install() {
    emake DESTDIR="${ED}" install
    emake DESTDIR="${ED}" install-private-headers
    # patchelf --set-soname libtcl8.6.so "${D}"/usr/lib/libtcl8.6.so

    # private headers
    insinto /usr/include

    fperms 755 /usr/lib/libtcl8.6.so
    fperms 644 /usr/lib/libtclstub8.6.a

    dosym tclsh8.6 /usr/bin/tclsh
    mv "${ED}"/usr/share/man/man3/{Thread,Tcl_Thread}.3

    if use doc; then
        insinto /usr/share/doc/${PF}
        doins -r ${SPARENT}/html/*
    fi
}
