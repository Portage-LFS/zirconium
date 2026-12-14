EAPI=8
LICENSE=""

DESCRIPTION="programs for controlling the startup, running, and shutdown of the system."

HOMEPAGE="https://systemd.io/"

IUSE="man test"

SRC_URI="
    https://github.com/systemd/systemd/archive/v${PV}/systemd-${PV}.tar.gz
    man? ( https://anduin.linuxfromscratch.org/LFS/systemd-man-pages-${PV}.tar.xz )
"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"


# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-apps/acl
    sys-libs/glibc
    sys-apps/kmod
    app-arch/lz4
    app-arch/xz
    dev-libs/openssl
    sys-libs/pcre2
    sys-libs/libseccomp
    app-arch/zstd
    dev-libs/elfutils
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    app-arch/xz
    dev-util/gperf
    dev-build/meson
    sys-apps/coreutils
    sys-devel/gettext
    dev-python/markupsafe
    dev-python/jinja2
    dev-python/pyelftools
"

QA_FLAGS_IGNORED="usr/lib/systemd/boot/efi/.*"
QA_EXECSTACK="usr/lib/systemd/boot/efi/*"

src_configure() {
    sed -e 's/GROUP="render"/GROUP="video"/' -e 's/GROUP="sgx", //' -i rules.d/50-udev-default.rules.in || die
    meson setup build --prefix=/usr --libdir=/usr/lib --buildtype=release \
                      -D default-dnssec=no -D firstboot=false  \
                      -D install-tests=false -D ldconfig=false \
                      -D sysusers=false -D rpmmacrosdir=no -D seccomp=enabled \
                      -D homed=disabled -D man=disabled -D mode=release \
                      -D pamconfdir=no -D dev-kvm-mode=0660 -D nobody-group=nogroup \
                      -D sysupdate=disabled -D ukify=disabled -D docdir=/usr/share/doc/systemd-${PV} \
                      -D efi=true -D bootloader=enabled -D sbat-distro="zlfs" -D sbat-distro-summary="Zirconium" \
                      -D sbat-distro-url="https://zedmatrix.github.io/ZirconiumOS/" || die "meson failed"
}

src_compile() {
    ninja -C build || die "ninja compile failed"
}

src_test() {
    ninja -C build test || die "ninja test failed"
}

src_install() {
    DESTDIR="${D}" ninja -C build install || die "ninja install failure"

    if use man; then
        doman "${WORKDIR}/systemd-man-pages-${PV}"/man*/* || die
    fi
}

pkg_postinst() {
    elog "Setting up systemd for first time boot"
    systemd-machine-id-setup
    systemctl preset-all
}
