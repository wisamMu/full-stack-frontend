output "website_url" {
  value = "http://${aws_s3_bucket_website_configuration.web.website_endpoint}"
}

output "gha_role_arn" {
  value     = aws_iam_role.gha.arn
  sensitive = true
}
