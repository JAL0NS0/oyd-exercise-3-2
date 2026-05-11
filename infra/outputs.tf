output "invoke_url" {
  description = "APIGW HTTP API invoke URL"
  value       = module.compute_lambda.invoke_url
}