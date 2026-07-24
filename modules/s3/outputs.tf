output "domain_name" {
  value       = aws_s3_bucket.mybucket.bucket_regional_domain_name
}

output "cloudfront_acl" {
  value       = aws_cloudfront_origin_access_control.default.id
}

output "arn" {
  value       = aws_s3_bucket.mybucket.arn
}

output "bucket" {
  value       = aws_s3_bucket.mybucket.bucket
}
