# Launch S3
module "s3_website" {
  source      = "./modules/S3"
  bucket_name = "staticpart2kamilterraform"
  cloudfront_arn = module.cloudfront_website.cloudfront_arn
  tags = {
    Enviroment = "us-east-1"
    Owner = "kdyga"
  }
}

# Launch CloudFront
module "cloudfront_website" {
  source             = "./modules/CloudFront"
  bucket_domain_name = module.s3_website.bucket_domain_name
  bucket_id          = module.s3_website.bucket_id
  tags = {
    Enviroment = "us-east-1"
    Owner = "kdyga"
  }
}


# URL to open
output "website_url" {
  value = "https://${module.cloudfront_website.cloudfront_url}"
}