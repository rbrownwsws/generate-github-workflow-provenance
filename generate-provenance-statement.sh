#!/usr/bin/env bash
set -euo pipefail

case "${GITHUB_EVENT_NAME}" in
  "create"|"release"|"push"|"workflow_dispatch")
    ;;
  *)
    echo "::error::Attestation cannot be generated with event \"${GITHUB_EVENT_NAME}\". See https://github.com/actions/buildtypes/blob/606f10916d446f92bf934719bffa405a0110ec4d/workflow/v1/README.md"
    exit 1
    ;;
esac

if [[ ! -f "${SUBJECT_FILE}" ]]; then
  echo "::error::No file exists at ${SUBJECT_FILE}"
  exit 1;
fi

SUBJECT_NAME=$(basename "${SUBJECT_FILE}")
SUBJECT_SHA256=$(sha256sum "${SUBJECT_FILE}" | cut -d ' ' -f1)

WORKFLOW_PATH="${GITHUB_WORKFLOW_REF#${GITHUB_REPOSITORY}/}"
WORKFLOW_PATH="${WORKFLOW_PATH%@${GITHUB_REF}}"

jq \
  --null-input \
  --from-file "${GITHUB_ACTION_PATH}/github-workflow-provenance.jq" \
  --arg subject_name "${SUBJECT_NAME}" \
  --arg subject_sha256 "${SUBJECT_SHA256}" \
  --arg workflow_ref "${GITHUB_REF}" \
  --arg workflow_repository "${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}" \
  --arg workflow_path "${WORKFLOW_PATH}" \
  --arg github_event_name "${GITHUB_EVENT_NAME}" \
  --arg github_repository_id "${GITHUB_REPOSITORY_ID}" \
  --arg github_repository_owner_id "${GITHUB_REPOSITORY_OWNER_ID}" \
  --arg github_runner_environment "${RUNNER_ENVIRONMENT}" \
  --arg resolved_dependencies_uri "git+${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}@${GITHUB_REF}" \
  --arg resolved_dependencies_gitcommit "${GITHUB_SHA}" \
  --arg run_details_builder_id "${GITHUB_SERVER_URL}/${JOB_WORKFLOW_REF}" \
  --arg run_details_invocation_id "${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}/attempts/${GITHUB_RUN_ATTEMPT}" \
  > "${OUTPUT_FILE}"
