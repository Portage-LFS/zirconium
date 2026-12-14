EAPI=8

DESCRIPTION="The Bash package contains the Bourne-Again Shell."

HOMEPAGE="https://www.gnu.org/software/bash/"

MY_PV=${PV/_p*}
MY_PV=${MY_PV/_/-}
MY_P=${PN}-${MY_PV}

# Determine the patchlevel. See https://ftp.gnu.org/gnu/bash/bash-5.3-patches/.
case ${PV} in
	*_p*)
		PLEVEL=${PV##*_p}
		MY_DOC_VER="${MY_PV}.${PLEVEL}"
		;;
	*)
		PLEVEL=0
		MY_DOC_VER="${MY_PV}"
		;;
esac
S="${WORKDIR}/${MY_P}"
LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="test"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/bash/bash-${MY_PV}.tar.gz"

PATCHES=()

# pre download patchset so chroot wget isn't available
if (( PLEVEL > 0 )); then
    for ((i=1; i<=PLEVEL; i++)); do
        printf -v patch "bash53-%03d" "${i}"
        PATCHES+=( "${FILESDIR}/${patch}" )
    done
fi

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/ncurses
    sys-libs/readline
"

# Build-time dependencies that are executed during the emerge process,
BDEPEND=""

src_prepare() {
    (( PLEVEL > 0 )) && eapply -p0 "${PATCHES[@]}"
    eapply_user
}

src_configure() {
    ${S}/configure --prefix=/usr \
            --without-bash-malloc \
            --with-installed-readline \
            --docdir=/usr/share/doc/bash-${MY_DOC_VER}
}

src_compile() {
    emake
}

src_test() {
    unset -v A
    emake tests
}

src_install() {
	emake DESTDIR="${D}" install
}

pkg_postinst() {
    einfo "Replace the shell that is currently being run with a new one"
    einfo "exec /usr/bin/bash --login"
}
