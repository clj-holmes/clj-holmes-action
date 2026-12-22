#!/bin/bash
set -euo pipefail

rules_repository="$1"
output_type="$2"
output_file="$3"
fail_on_result="$4"
verbose="$5"
path="${6:-}"

if [[ -n "${path}" ]]; then
  cd "${path}"
fi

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
clj-holmes scan -p . "${fail_flag}" "${verbose_flag}" "${output_args[@]}"
