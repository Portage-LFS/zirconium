EAPI=8

LICENSE=""

DESCRIPTION="Provides a way to load and enumerate PKCS #11 (a Cryptographic Token Interface Standard) modules."

HOMEPAGE="
    https://p11-glue.github.io/p11-glue/p11-kit.html
    https://github.com/p11-glue/p11-kit
"

SRC_URI="https://github.com/p11-glue/p11-kit/releases/download/${PV}/p11-kit-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

PATCHES="
    ${FILESDIR}/${PN}_trust-compat.patch
"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"
# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND="
    dev-libs/libtasn1
    dev-libs/libffi
"

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    ${RDEPEND}
    sys-libs/glibc
    dev-build/meson
    dev-build/ninja
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    meson setup p11-build --prefix=/usr \
                          --buildtype=release \
                          -D trust_paths=/etc/pki/anchors || die
}

src_compile() {
    ninja -C p11-build || die
}

src_test() {
    ninja -C p11-build test
}

src_install() {
    DESTDIR="${D}" ninja -C p11-build install || die

    dosym /usr/libexec/p11-kit/trust-extract-compat /usr/bin/update-ca-certificates
    dosym pkcs11/p11-kit-trust.so /usr/lib/libnssckbi.so
}
