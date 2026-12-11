#!/usr/bin/env bash

if [ -z "$(which jq)" ]; then
    echo "Please install 'jq'"
    exit 1
fi

SCRIPT_DIR=$(cd $(dirname ${BASH_SOURCE[0]}); pwd)
DOTFILES_SETTINGS_JSON_PATH="${SCRIPT_DIR}/settings.base.json"
CLAUDE_SETTINGS_JSON_PATH="${HOME}/.claude/settings.json"

if [ ! -e "${CLAUDE_SETTINGS_JSON_PATH}" ]; then
    cp "${DOTFILES_SETTINGS_JSON_PATH}" "${CLAUDE_SETTINGS_JSON_PATH}" || exit 1
    exit 0
fi

tmpdir=$(mktemp -d)
trap "rm -rf '${tmpdir}'" EXIT

jq --indent 4 -s ".[0] * .[1]" "${CLAUDE_SETTINGS_JSON_PATH}" "${DOTFILES_SETTINGS_JSON_PATH}" > "${tmpdir}/s.json" && mv "${tmpdir}/s.json" "${CLAUDE_SETTINGS_JSON_PATH}"

