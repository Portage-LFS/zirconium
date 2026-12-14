EAPI=8

DESCRIPTION="A software library that implements a self-contained, serverless, zero-configuration, transactional SQL database engine."

HOMEPAGE="https://sqlite.org/"

LICENSE=""
SLOT="0"
KEYWORDS="amd64"
IUSE="doc"

my_pv() {
    local v=${1:-${PV}}
    local major minor patch build
    major=$(ver_cut 1 "${v}")
    minor=$(ver_cut 2 "${v}")
    patch=$(ver_cut 3 "${v}")
    build=$(ver_cut 4 "${v}")
    printf "%d%02d%02d%02d" \
        "$((10#${major:-0}))" \
        "$((10#${minor:-0}))" \
        "$((10#${patch:-0}))" \
        "$((10#${build:-0}))"
}

MY_PV=$(my_pv)

SRC_URI="
    https://sqlite.org/2026/sqlite-autoconf-${MY_PV}.tar.gz
    doc? ( https://sqlite.org/2026/sqlite-doc-${MY_PV}.zip )
"

S="${WORKDIR}/sqlite-autoconf-${MY_PV}"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/zlib
"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() {
    ${S}/configure --prefix=/usr \
                   --soname=legacy \
                   --disable-rpath \
                   --disable-static \
                   --enable-fts{4,5} \
          CPPFLAGS="-D SQLITE_ENABLE_COLUMN_METADATA=1 \
                    -D SQLITE_ENABLE_UNLOCK_NOTIFY=1 \
                    -D SQLITE_ENABLE_DBSTAT_VTAB=1 \
                    -D SQLITE_SECURE_DELETE=1"
}

src_compile() {
	emake
}

src_install() {
    emake DESTDIR="${D}" install

    if use doc; then
        docinto html
        dodoc -r "${WORKDIR}/sqlite-doc-${MY_PV}"/*
        docompress -x /usr/share/doc/${PF}/html
    fi
}
