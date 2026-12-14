EAPI=8

LICENSE=""

DESCRIPTION="The package management and distribution system for Zirconium/Gentoo"

HOMEPAGE="https://wiki.gentoo.org/wiki/Project:Portage"

SRC_URI="https://github.com/gentoo/portage/archive/refs/tags/portage-${PV}.tar.gz"
S="${WORKDIR}/portage-${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

EPYTHON="python3.14"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    app-arch/tar
    dev-build/meson
    dev-build/ninja
    sys-apps/sed
    sys-devel/patch
"

RDEPEND="
    app-arch/tar
    app-arch/zstd
    app-arch/bzip2
    dev-util/pax-utils
    dev-lang/python
    sys-apps/findutils
    app-shells/bash
    sys-apps/sed
    sys-apps/util-linux
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="${RDEPEND}"

src_configure() {
    meson setup build --prefix=/usr \
                      --sysconfdir=/etc \
                      --localstatedir=/var \
                      -D code-only=true \
                      -D portage-bindir="/usr/lib/portage/${EPYTHON}" \
                      -D docdir="/usr/share/doc/${P}" || die
}

src_compile() {
    ninja -C build || die
}

src_install() {
    DESTDIR="${D}" ninja -C build install || die
}
