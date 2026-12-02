#!/usr/bin/env bash
set -euo pipefail

action_path="./action.yml"
readme_path="./README.md"

docs_file="$(mktemp)"
actdocs generate --omit "${action_path}" >"${docs_file}"

sed -i -e "/actdocs:start/,/actdocs:end/c\<!-- actdocs:start -->\n\n<!-- actdocs:end -->" "${readme_path}"
sed -i "/actdocs:start/r ${docs_file}" "${readme_path}"
rm -f "${docs_file}"
