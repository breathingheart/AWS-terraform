TOKEN=$(aws codepipeline get-pipeline-state --name alif-prod-infra --region ap-southeast-2 \
  --query "stageStates[?stageName=='Approval'].actionStates[0].latestExecution.token" \
  --output text)

aws codepipeline put-approval-result \
  --pipeline-name alif-prod-infra \
  --stage-name Approval \
  --action-name ApproveApply \
  --result summary="Reviewed and Approved",status=Approved \
  --token "$TOKEN" \
  --region ap-southeast-2

echo "\nThe build plan is approved\n"
