#!/usr/bin/env bats

setup() {
    local tool

    for tool in ssh scp; do
        printf '#!/bin/sh\necho "%s"; printf "<%%s>\\n" "$@"\n' "${tool}" >"${BATS_TEST_TMPDIR}/${tool}"
        chmod +x "${BATS_TEST_TMPDIR}/${tool}"
    done
    PATH="${BATS_TEST_TMPDIR}:${PATH}"
    source "${BATS_TEST_DIRNAME}/../home/dot_config/alias/common.sh"
}

@test "ssh and scp pass SSH_CONFIG with -F when it is set" {
    local tool

    SSH_CONFIG="/tmp/a dir/config"
    for tool in ssh scp; do
        run "${tool}" host "two words"
        [ "${output}" = "${tool}"$'\n<-F>\n</tmp/a dir/config>\n<host>\n<two words>' ]
    done
}

@test "ssh and scp run plain when SSH_CONFIG is unset" {
    local tool

    unset SSH_CONFIG
    for tool in ssh scp; do
        run "${tool}" host "two words"
        [ "${output}" = "${tool}"$'\n<host>\n<two words>' ]
    done
}
