# Launch S3
module "s3_website" {
  source         = "./modules/S3"
  bucket_name    = "staticpart2kamilterraform"
  cloudfront_arn = module.cloudfront_website.cloudfront_arn
  tags = {
    Enviroment = "us-east-1"
    Owner      = "kdyga"
  }
}

# Launch WAF
module "waf" {
  source = "./modules/WAF"
  tags = {
    Enviroment = "us-east-1"
    Owner      = "kdyga"
  }
}

# Launch Logging
module "logging" {
  source      = "./modules/Logging"
  bucket_name = "staticpart3logging"
}
# Launch CloudFront
module "cloudfront_website" {
  source             = "./modules/CloudFront"
  bucket_domain_name = module.s3_website.bucket_domain_name
  bucket_id          = module.s3_website.bucket_id
  web_acl_arn        = module.waf.web_acl_arn
  logging_bucket     = module.logging.bucket_domain_name
  tags = {
    Enviroment = "us-east-1"
    Owner      = "kdyga"
  }
}

# URL to open
output "website_url" {
  value = "https://${module.cloudfront_website.cloudfront_url}"
}