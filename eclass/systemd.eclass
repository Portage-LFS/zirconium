if [[ -z ${_SYSTEMD_ECLASS} ]]; then
_SYSTEMD_ECLASS=1

case ${EAPI} in
    7|8) ;;
    *) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

_systemd_get_dir() {
    [[ ${#} -eq 2 ]] || die "Usage: ${FUNCNAME} <variable-name> <fallback-directory>"
    local variable=${1} fallback=${2} d

    if $(pkgconf --exists systemd); then
        d=$(pkgconf --variable="${variable}" systemd) || die
    else
        d="${fallback}"
    fi

    echo "${d}"
}

# @FUNCTION: systemd_get_systemunitdir
# @DESCRIPTION:
# Output the path for the systemd system unit directory (not including
# ${D}).  This function always succeeds, even if systemd is not
# installed.
systemd_get_systemunitdir() {
    debug-print-function ${FUNCNAME} "$@"

    _systemd_get_dir systemdsystemunitdir /usr/lib/systemd/system
}

# @FUNCTION: systemd_get_userunitdir
# @DESCRIPTION:
# Output the path for the systemd user unit directory (not including
# ${D}). This function always succeeds, even if systemd is not
# installed.
systemd_get_userunitdir() {
    debug-print-function ${FUNCNAME} "$@"

    _systemd_get_dir systemduserunitdir /usr/lib/systemd/user
}

# @FUNCTION: systemd_dounit
# @USAGE: <unit>...
# @DESCRIPTION:
# Install systemd unit(s). Uses doins, thus it is fatal.
systemd_dounit() {
    debug-print-function ${FUNCNAME} "$@"

    (
        insopts -m 0644
        insinto "$(systemd_get_systemunitdir)"
        doins "${@}"
    )
}

# @FUNCTION: systemd_newunit
# @USAGE: <old-name> <new-name>
# @DESCRIPTION:
# Install systemd unit with a new name. Uses newins, thus it is fatal.
systemd_newunit() {
    debug-print-function ${FUNCNAME} "$@"

    (
        insopts -m 0644
        insinto "$(systemd_get_systemunitdir)"
        newins "${@}"
    )
}

# @FUNCTION: systemd_douserunit
# @USAGE: <unit>...
# @DESCRIPTION:
# Install systemd user unit(s). Uses doins, thus it is fatal.
systemd_douserunit() {
    debug-print-function ${FUNCNAME} "$@"

    (
        insopts -m 0644
        insinto "$(systemd_get_userunitdir)"
        doins "${@}"
    )
}

# @FUNCTION: systemd_newuserunit
# @USAGE: <old-name> <new-name>
# @DESCRIPTION:
# Install systemd user unit with a new name. Uses newins, thus it
# is fatal.
systemd_newuserunit() {
    debug-print-function ${FUNCNAME} "$@"

    (
        insopts -m 0644
        insinto "$(systemd_get_userunitdir)"
        newins "${@}"
    )
}

fi
