#!/bin/bash
set -euo pipefail

rules_repository="$1"
output_type="$2"
output_file="$3"
fail_on_result="$4"
verbose="$5"
path="${6:-.}"

if [[ "${path}" == /* ]]; then
  echo "Scan path must be relative to the repository root: ${path}" >&2
  exit 1
fi

if [[ ! -d "${path}" ]]; then
  echo "Scan directory does not exist: ${path}" >&2
  exit 1
fi

workspace_root="$(pwd -P)"
resolved_path="$(cd -- "${path}" && pwd -P)"
if [[ "${resolved_path}" != "${workspace_root}" && "${resolved_path}" != "${workspace_root}/"* ]]; then
  echo "Scan path must stay within the workspace: ${path}" >&2
  exit 1
fi

scan_path=".${resolved_path#"$workspace_root"}"

if [[ "${verbose}" == "true" ]]; then
  verbose_flag="--verbose"
else
  verbose_flag="--no-verbose"
fi

if [[ "${fail_on_result}" == "true" ]]; then
  fail_flag="--fail-on-result"
else
  fail_flag="--no-fail-on-result"
fi

output_args=(-t "${output_type}")
if [[ "${output_type}" != "stdout" ]]; then
  output_args+=(-o "${output_file}")
fi

clj-holmes fetch-rules -r "${rules_repository}"
clj-holmes scan -p "${scan_path}" "${fail_flag}" "${verbose_flag}" "${output_args[@]}"
