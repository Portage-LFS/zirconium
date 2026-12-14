EAPI=8

LICENSE=""

DESCRIPTION="The IPRoute2 package contains programs for basic and advanced IPV4-based networking."

HOMEPAGE="https://www.kernel.org/pub/linux/utils/net/iproute2/"

SRC_URI="https://www.kernel.org/pub/linux/utils/net/iproute2/iproute2-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    dev-libs/elfutils
    sys-libs/glibc
    sys-libs/libcap
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    # remove package that requires berkeley db
    sed -i /ARPD/d Makefile || die
    rm -fv man/man8/arpd.8 || die
}

src_compile() {
    emake NETNS_RUN_DIR=/run/netns
}

src_install() {
    emake DESTDIR="${D}" SBINDIR=/usr/sbin install
    docinto /usr/share/doc/iproute2-${PV}
    dodoc COPYING README*
}
