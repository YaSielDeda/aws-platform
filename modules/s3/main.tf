resource "aws_s3_bucket" "mybucket" {
  bucket = var.site_name
  # region = var.region

  tags = {
    Name = var.site_name
  }
}

resource "aws_s3_bucket_public_access_block" "mybucket_acl" {
  bucket = aws_s3_bucket.mybucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_cloudfront_origin_access_control" "default" {
  name                              = "default-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}