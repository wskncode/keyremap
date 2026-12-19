#!/bin/bash
# ══════════════════════════════════════════════════════════════════════════
#  KeyReMap — Complete Uninstaller (by wskncode)
#  Copyright (c) 2026 wskncode. All rights reserved.
#  Official page: https://wskncode.github.io/keyremap/
#  Support: wskncode@gmail.com | License: Freeware (no resale/rebranding)
#
#  Removes everything KeyReMap 2.x and 1.x installed, without needing the
#  downloaded zip:
#    • the startup and login background jobs (current and legacy labels)
#    • /Library/Keyboard Layouts/JIStoUS.keylayout
#    • the 16 hardware key moves on the built-in keyboard, keeping any
#      mapping that was already there before KeyReMap (e.g. Caps Lock → F20)
#
#  Usage:
#    curl -fsSL https://wskncode.github.io/keyremap/uninstall.sh | sudo bash
#
#  Safe to run twice. Missing files are not an error.
# ══════════════════════════════════════════════════════════════════════════

VERSION="2.0.2"

LAYOUT_DST="/Library/Keyboard Layouts/JIStoUS.keylayout"

LABEL="com.wskncode.keyremap"
LEGACY_LABEL="com.keyremap.keys"

BUILTIN='{"Built-In":true,"PrimaryUsagePage":1,"PrimaryUsage":6}'
PAIRS="91:E3 90:E7 1E:35 1F:1E 20:1F 21:20 22:21 23:22 24:23 25:24 26:25 27:26 2D:27 2E:2D 89:2E 32:31"

banner() { echo; echo "── $* "; }
ok()     { echo "  ✓  $*"; }
note()   { echo "  ·  $*"; }

# Hidden switch used for safe testing on a Mac that still has KeyReMap
# installed: prints what it would do instead of touching anything.
DRYRUN=""
[[ "${KEYREMAP_DRYRUN:-}" == "1" ]] && DRYRUN="1"

usage() { printf %d $((0x700000000 + 0x$1)); }
entry() { printf '{"HIDKeyboardModifierMappingSrc":%s,"HIDKeyboardModifierMappingDst":%s}' "$1" "$2"; }

# Mappings someone else put on the built-in keyboard (on some Macs macOS
# itself adds Caps Lock → F20), minus ours: kept as they are.
foreign_entries() {
    local ours=" " p
    for p in $PAIRS; do ours+="$(usage "${p%:*}") "; done
    hidutil property --matching "$BUILTIN" --get UserKeyMapping 2>/dev/null | awk -v ours="$ours" '
        /MappingDst/ { gsub(/[^0-9]/, "", $3); d = $3 }
        /MappingSrc/ { gsub(/[^0-9]/, "", $3)
                       if (index(ours, " " $3 " ") == 0)
                           printf "%s{\"HIDKeyboardModifierMappingSrc\":%s,\"HIDKeyboardModifierMappingDst\":%s}", (n++ ? "," : ""), $3, d }'
}

if [[ $EUID -ne 0 && -z "$DRYRUN" ]]; then
    echo "KeyReMap uninstall needs administrator rights. Run this one command:"
    echo
    echo "  curl -fsSL https://wskncode.github.io/keyremap/uninstall.sh | sudo bash"
    echo
    exit 1
fi

# When run with sudo, SUDO_USER is the actual logged-in user (not root).
REAL_USER="${SUDO_USER:-${USER:-root}}"
REAL_UID=$(id -u "$REAL_USER" 2>/dev/null || echo 0)
REAL_HOME=$(dscl . -read "/Users/$REAL_USER" NFSHomeDirectory 2>/dev/null | awk '{print $2}')
if [[ -z "$REAL_HOME" ]]; then REAL_HOME=$(eval echo "~$REAL_USER" 2>/dev/null); fi
if [[ -z "$REAL_HOME" ]]; then REAL_HOME="/Users/$REAL_USER"; fi

DAEMON_PLIST="/Library/LaunchDaemons/$LABEL.plist"
AGENT_PLIST="$REAL_HOME/Library/LaunchAgents/$LABEL.plist"
LEGACY_DAEMON_PLIST="/Library/LaunchDaemons/$LEGACY_LABEL.plist"
LEGACY_AGENT_PLIST="$REAL_HOME/Library/LaunchAgents/$LEGACY_LABEL.plist"

echo
echo "── KeyReMap Uninstaller v$VERSION (by wskncode)"
[[ -n "$DRYRUN" ]] && note "Test mode: nothing is changed on this Mac."
note "User: $REAL_USER   Home: $REAL_HOME"

# 1. Background jobs (current and legacy), system and per-login.
for L in "$LABEL" "$LEGACY_LABEL"; do
    if [[ -n "$DRYRUN" ]]; then
        note "Would unload system/$L and gui/$REAL_UID/$L"
    else
        launchctl bootout "system/$L"              2>/dev/null || true
        launchctl bootout "gui/$REAL_UID/$L"       2>/dev/null || true
    fi
done

for P in "$DAEMON_PLIST" "$AGENT_PLIST" "$LEGACY_DAEMON_PLIST" "$LEGACY_AGENT_PLIST"; do
    if [[ -n "$DRYRUN" ]]; then
        [[ -e "$P" ]] && note "Would remove $P"
    else
        rm -f "$P" 2>/dev/null || true
    fi
done
ok "Startup and login jobs removed."

# 2. Keyboard layout file.
if [[ -n "$DRYRUN" ]]; then
    [[ -e "$LAYOUT_DST" ]] && note "Would remove $LAYOUT_DST"
else
    rm -f "$LAYOUT_DST" 2>/dev/null || true
fi
ok "Keyboard layout removed."

# 3. Key moves on the built-in keyboard: drop ours, keep anything else.
FOREIGN=$(foreign_entries)
if [[ -n "$DRYRUN" ]]; then
    note "Would keep other mappings: ${FOREIGN:-none}"
else
    hidutil property --matching "$BUILTIN" --set "{\"UserKeyMapping\":[${FOREIGN}]}" >/dev/null 2>&1 || true
fi
ok "Key moves removed from the built-in keyboard."

echo
echo "  Manual steps remain:"
echo "  1. System Settings → Keyboard → Input Sources → Edit: remove '[US]®'."
echo "  2. Restart."
echo
if [[ -n "$DRYRUN" ]]; then
    echo "✓ Test mode finished. Nothing was removed."
else
    echo "✓ KeyReMap removed."
fi
exit 0
