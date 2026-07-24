# output "arn" {
#   value       = aws_cloudfront_distribution.s3_distribution.arn
# }

output "cloudfront_domain" {
  value = aws_cloudfront_distribution.s3_distribution.domain_name
}

output "acm_certificate_arn" {
  value = aws_acm_certificate.cert.arn
}

output "zone_id" {
  value = aws_route53_zone.my_domain.zone_id
}
