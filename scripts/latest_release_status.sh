echo "\nPipeline status:"
CONN_ARN=$(terraform output -raw codestar_connection_arn)
aws codestar-connections get-connection --connection-arn "$CONN_ARN" \
  --query 'Connection.ConnectionStatus' --output text --region ap-southeast-2

echo "\nLatest release status:"
aws codepipeline get-pipeline-state --name alif-prod-infra --region ap-southeast-2 \
  --query 'stageStates[].[stageName,latestExecution.status]' --output table

echo "\n"
