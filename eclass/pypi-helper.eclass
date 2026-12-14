# @EXAMPLE:
# @CODE
# inherit pypi
#
# SRC_URI="$(pypi_sdist_url "${PN^}" "${PV}")"
# S=${WORKDIR}/${P^}
# @CODE

case ${EAPI} in
	7|8) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_PYPI_ECLASS} ]]; then
_PYPI_ECLASS=1

# Example use:
# @CODE
# PYPI_PN=${PN/-/.}
# @CODE
: "${PYPI_PN:=${PN}}"

# @FUNCTION: _pypi_normalize_name
# @INTERNAL
# @USAGE: <name>
# @DESCRIPTION:
# Internal normalization function, returns the result
# via _PYPI_NORMALIZED_NAME variable.
pypi_normalize_name() {
    [[ ${#} -ne 1 ]] && die "Usage: ${FUNCNAME} <name>"
    # NB: it's fine to alter it unconditionally since this function is
    # always called from a subshell or in global scope
    # (via _pypi_set_globals)
    shopt -s extglob
    local name=${1//+([._-])/_}
    shopt -u extglob
    PYPI_NORMALIZED_NAME="${name,,}"
}

# @FUNCTION: _pypi_sdist_url
# @INTERNAL
# @USAGE: [--no-normalize] [<project> [<version> [<suffix>]]]
# @DESCRIPTION:
# Internal sdist generated, returns the result via _PYPI_SDIST_URL
# variable.
pypi_sdist_url() {
    local normalize=1
    if [[ ${1} == --no-normalize ]]; then
        normalize=
        shift
    fi

    if [[ ${#} -gt 3 ]]; then
        die "Usage: ${FUNCNAME} [--no-normalize] <project> [<version> [<suffix>]]"
    fi

    local project=${1-"${PYPI_PN}"}
    local version=${2-"${PV}"}
    local suffix=${3-.tar.gz}
    local PYPI_NORMALIZED_NAME=${project}
    [[ ${normalize} ]] && pypi_normalize_name "${PYPI_NORMALIZED_NAME}"
	echo "https://files.pythonhosted.org/packages/source/${project::1}/${project}/${PYPI_NORMALIZED_NAME}-${version}${suffix}"
}

pypi_wheel_name() {
    if [[ ${#} -gt 4 ]]; then
        die "Usage: ${FUNCNAME} <project> [<version> [<python-tag> [<abi-platform-tag>]]]"
    fi

    local PYPI_NORMALIZED_NAME
    pypi_normalize_name "${1:-"${PYPI_PN}"}"
    local version=${2-"$(pypi_translate_version "${PV}")"}
    local pytag=${3-py3}
    local abitag=${4-none-any}
    echo "${PYPI_NORMALIZED_NAME}-${version}-${pytag}-${abitag}.whl"
}
