#!/usr/bin/env bash
set -euo pipefail

REGION="${1:-ap-southeast-2}"
PIPELINE="${2:-alif-prod-infra}"
STAGE="${3:-Plan}"

EXEC_ID=$(aws codepipeline list-pipeline-executions \
  --pipeline-name "$PIPELINE" \
  --region "$REGION" \
  --no-paginate \
  --query 'pipelineExecutionSummaries[0].pipelineExecutionId' \
  --output text | head -n 1)

if [[ -z "$EXEC_ID" || "$EXEC_ID" == "None" ]]; then
  echo "No pipeline execution found for $PIPELINE in $REGION" >&2
  exit 1
fi

BUILD_ID=$(aws codepipeline list-action-executions \
  --pipeline-name "$PIPELINE" \
  --region "$REGION" \
  --filter "pipelineExecutionId=$EXEC_ID" \
  --query "actionExecutionDetails[?stageName=='${STAGE}'].output.executionResult.externalExecutionId | [0]" \
  --output text)

if [[ -z "$BUILD_ID" || "$BUILD_ID" == "None" ]]; then
  echo "No externalExecutionId found for stage '$STAGE' in execution $EXEC_ID" >&2
  exit 1
fi

read -r GROUP STREAM < <(aws codebuild batch-get-builds \
  --ids "$BUILD_ID" \
  --region "$REGION" \
  --query 'builds[0].[logs.groupName, logs.streamName]' \
  --output text)

if [[ -z "$GROUP" || "$GROUP" == "None" || -z "$STREAM" || "$STREAM" == "None" ]]; then
  echo "No CloudWatch log group/stream found for build $BUILD_ID" >&2
  exit 1
fi

echo "Checking $PIPELINE ($REGION) | Exec: $EXEC_ID | Stage: $STAGE | Build: $BUILD_ID"

aws logs get-log-events \
  --log-group-name "$GROUP" \
  --log-stream-name "$STREAM" \
  --region "$REGION" \
  --query 'events[].message' \
  --output text \
  | grep -iE "AccessDenied|not authorized|UnauthorizedOperation" || echo "no denied actions in $STAGE"
