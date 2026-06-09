# 1. OAC
resource "aws_cloudfront_origin_access_control" "this" {
  name                              = "s3-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# 2. Distribution
resource "aws_cloudfront_distribution" "this" {
  origin {
    domain_name              = var.bucket_domain_name
    origin_id                = "S3Origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.this.id
  }

  enabled             = true
  web_acl_id          = var.web_acl_arn
  default_root_object = "index.html"

  default_cache_behavior {
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    target_origin_id       = "S3Origin"
    viewer_protocol_policy = "redirect-to-https"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  # Handling erros 4xx 
  custom_error_response {
    error_code            = 404
    response_code         = 404
    response_page_path    = "/4xx.html"
    error_caching_min_ttl = 300
  }

  # Handling errors 5xx
  custom_error_response {
    error_code            = 500
    response_code         = 500
    response_page_path    = "/5xx.html"
    error_caching_min_ttl = 300
  }
}

output "cloudfront_url" {
  value = aws_cloudfront_distribution.this.domain_name
}

output "cloudfront_arn" {
  value = aws_cloudfront_distribution.this.arn
}