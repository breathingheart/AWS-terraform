echo "\n"

curl -i https://dyd1s19gf93qe.cloudfront.net/api/health
curl -s https://dyd1s19gf93qe.cloudfront.net/api/products | python3 -m json.tool
aws elbv2 describe-target-health --region ap-southeast-2 \
  --target-group-arn arn:aws:elasticloadbalancing:ap-southeast-2:292743064473:targetgroup/alif-prod-api/478f26dcfea64a0b \
  --query 'TargetHealthDescriptions[].TargetHealth.State' --output text

echo "\n"
