EAPI=8

DESCRIPTION="High-quality data compressor used by portage"
HOMEPAGE="https://sourceware.org/bzip2/"
SRC_URI="https://www.sourceware.org/pub/bzip2/bzip2-${PV}.tar.gz"

SLOT="0"
KEYWORDS="amd64"

PATCHES=(
    "${FILESDIR}/${P}-install_docs-1.patch"
)

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_prepare() {
    default

    sed -i 's@\(ln -s -f \)$(PREFIX)/bin/@\1@' Makefile || die
    sed -i 's@(PREFIX)/man@(PREFIX)/share/man@g' Makefile || die
}

src_configure() { :; }

src_compile() {
    emake -f Makefile-libbz2_so
    emake clean
    emake
}

src_install() {
    emake PREFIX="${ED}/usr" install

    # replace the static bzip2 with the shared build
    newbin bzip2-shared bzip2
    dosym bzip2 /usr/bin/bzcat
    dosym bzip2 /usr/bin/bzunzip2

    # shared library plus the unversioned link needed for linking
    dolib.so libbz2.so.*
    dosym libbz2.so.1.0.8 /usr/lib/libbz2.so

    rm "${ED}/usr/lib/libbz2.a" || die
}
