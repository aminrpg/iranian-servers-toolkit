#!/usr/bin/env bats
#
# Test suite for the Iranian Servers Toolkit.
#
# These tests source start.sh (whose entry-point guard makes sourcing
# side-effect-free: no root check, no interactive menu) and exercise the
# non-interactive functions and CLI contract. They run in CI; to run them
# locally install bats and run `bats tests/` from the repository root.

setup() {
    # Sourcing runs no menu and triggers no root exit thanks to the
    # entry-point guard in start.sh.
    source "$BATS_TEST_DIRNAME/../start.sh"
}

@test "print_version output contains the version string" {
    run print_version
    [ "$status" -eq 0 ]
    [[ "$output" == *"$TOOLKIT_VERSION"* ]]
}

@test "print_help lists every documented flag" {
    run print_help
    [ "$status" -eq 0 ]
    [[ "$output" == *"--status"* ]]
    [[ "$output" == *"--set-dns"* ]]
    [[ "$output" == *"--docker-mirror"* ]]
    [[ "$output" == *"--dry-run"* ]]
    [[ "$output" == *"--no-prompt"* ]]
}

@test "start.sh --version exits 0 and prints the version" {
    run bash "$BATS_TEST_DIRNAME/../start.sh" --version
    [ "$status" -eq 0 ]
    [[ "$output" == *"$TOOLKIT_VERSION"* ]]
}

@test "detect_distro sets a non-empty PKG_MANAGER" {
    run bash -c "source '$BATS_TEST_DIRNAME/../start.sh'; echo \"\$PKG_MANAGER\""
    [ "$status" -eq 0 ]
    [ -n "$output" ]
}

@test "apply_dns with DRY_RUN=1 exits 0, prints [DRY-RUN] and does not modify /etc/resolv.conf" {
    # Snapshot /etc/resolv.conf so we can prove the dry-run left it untouched,
    # whether or not the file already exists on this host.
    local before="$BATS_TEST_TMPDIR/resolv.before"
    if [ -e /etc/resolv.conf ]; then
        cat /etc/resolv.conf > "$before" 2>/dev/null || : > "$before"
    else
        printf 'ABSENT' > "$before"
    fi

    DRY_RUN=1
    run apply_dns Shecan
    [ "$status" -eq 0 ]
    [[ "$output" == *"[DRY-RUN]"* ]]

    local after="$BATS_TEST_TMPDIR/resolv.after"
    if [ -e /etc/resolv.conf ]; then
        cat /etc/resolv.conf > "$after" 2>/dev/null || : > "$after"
    else
        printf 'ABSENT' > "$after"
    fi
    [ "$(cat "$before")" = "$(cat "$after")" ]
}

@test "apply_dns rejects an unknown provider with a non-zero status" {
    run apply_dns definitely-not-a-provider
    [ "$status" -ne 0 ]
}

@test "confirm returns 0 immediately when NO_PROMPT=1 and reads no input" {
    NO_PROMPT=1
    # Closed stdin proves confirm never tries to read when --no-prompt is set.
    run bash -c "source '$BATS_TEST_DIRNAME/../start.sh'; NO_PROMPT=1; confirm 'proceed?' <&-"
    [ "$status" -eq 0 ]
}

@test "confirm returns non-zero on a 'no' answer when NO_PROMPT=0" {
    run bash -c "source '$BATS_TEST_DIRNAME/../start.sh'; NO_PROMPT=0; printf 'n\n' | confirm 'proceed?'"
    [ "$status" -ne 0 ]
}

@test "confirm returns 0 on a 'y' answer when NO_PROMPT=0" {
    run bash -c "source '$BATS_TEST_DIRNAME/../start.sh'; NO_PROMPT=0; printf 'y\n' | confirm 'proceed?'"
    [ "$status" -eq 0 ]
}

@test "apply_dns without --no-prompt aborts on 'no' and leaves /etc/resolv.conf untouched" {
    # A valid provider, DRY_RUN off, NO_PROMPT off, answering 'n' must abort
    # before any write and return non-zero, changing nothing.
    local before="$BATS_TEST_TMPDIR/resolv.before"
    if [ -e /etc/resolv.conf ]; then
        cat /etc/resolv.conf > "$before" 2>/dev/null || : > "$before"
    else
        printf 'ABSENT' > "$before"
    fi

    DRY_RUN=0
    NO_PROMPT=0
    run bash -c "printf 'n\n' | { source '$BATS_TEST_DIRNAME/../start.sh'; DRY_RUN=0; NO_PROMPT=0; apply_dns Shecan; }"
    [ "$status" -ne 0 ]
    [[ "$output" == *"Aborted."* ]]

    local after="$BATS_TEST_TMPDIR/resolv.after"
    if [ -e /etc/resolv.conf ]; then
        cat /etc/resolv.conf > "$after" 2>/dev/null || : > "$after"
    else
        printf 'ABSENT' > "$after"
    fi
    [ "$(cat "$before")" = "$(cat "$after")" ]
}
