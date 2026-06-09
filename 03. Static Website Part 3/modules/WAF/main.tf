resource "aws_wafv2_web_acl" "this" {
  name        = "cloudfront-rate-limit"
  description = "Limit 100 requests per minute per IP"
  scope       = "CLOUDFRONT" 

  default_action {
    allow {}
  }

  rule {
    name     = "IPRateLimit"
    priority = 1

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = 100
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "IPRateLimitMetric"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "WAFMainMetric"
    sampled_requests_enabled   = true
  }

  tags = var.tags
}