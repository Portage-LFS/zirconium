EAPI=8

LICENSE=""

DESCRIPTION="A small build system with a focus on speed."

HOMEPAGE="https://ninja-build.org/"

inherit shell-completion

# Point to any required sources; these will be automatically downloaded by Portage.
SRC_URI="https://github.com/ninja-build/ninja/archive/v${PV}/ninja-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

PATCHES="${FILESDIR}/ninja-${PV}_ninjajobs.patch"

SLOT="0"

KEYWORDS="amd64"

IUSE=""

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND="dev-lang/python"

src_configure() { :; }

src_compile() {
	python3 configure.py --bootstrap --verbose || die
}

src_install() {
    dobin ninja

    newbashcomp misc/bash-completion ninja
    newzshcomp misc/zsh-completion _ninja
}
