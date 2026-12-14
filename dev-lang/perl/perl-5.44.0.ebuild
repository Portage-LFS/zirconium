EAPI=8
DESCRIPTION="The Perl package contains the Practical Extraction and Report Language."

HOMEPAGE="https://www.perl.org/"

SRC_URI="https://www.cpan.org/src/5.0/perl-${PV}.tar.xz"
# S="${WORKDIR}/${P}"
SHORT_PV="${PV%.*}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
    app-arch/bzip2
    sys-libs/gdbm
    sys-libs/zlib
    sys-apps/less
    sys-libs/libxcrypt
"

src_configure() {
    export BUILD_ZLIB=False
    export BUILD_BZIP2=0
    bash ${S}/Configure -des -D prefix=/usr \
                             -D vendorprefix=/usr \
                             -D useshrplib \
                             -D usethreads \
                             -D privlib=/usr/lib/perl5/${SHORT_PV}/core_perl \
                             -D archlib=/usr/lib/perl5/${SHORT_PV}/core_perl \
                             -D sitelib=/usr/lib/perl5/${SHORT_PV}/site_perl \
                             -D sitearch=/usr/lib/perl5/${SHORT_PV}/site_perl \
                             -D vendorlib=/usr/lib/perl5/${SHORT_PV}/vendor_perl \
                             -D vendorarch=/usr/lib/perl5/${SHORT_PV}/vendor_perl \
                             -D man1dir=/usr/share/man/man1 \
                             -D man3dir=/usr/share/man/man3 \
                             -D pager="/usr/bin/less -isR" || die
}

src_compile() {
    emake
}

src_test() {
    if [[ ${EUID} == 0 ]] ; then
        ewarn "Test fails with a sandbox error (#328793) if run as root. Skipping tests..."
        return 0
    fi
    TEST_JOBS=$(nproc) nonfatal emake test_harness
}

src_install() {
    emake DESTDIR="${D}" install
}
