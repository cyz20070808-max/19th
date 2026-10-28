terraform {
  required_providers {
    huaweicloud = {
      source  = "huaweicloud/huaweicloud"
      version = ">= 1.50.0"
    }
  }
}

# 配置 Provider
provider "huaweicloud" {
  region = var.region
}

# 创建 OBS 桶（静态网站托管）
resource "huaweicloud_obs_bucket" "website" {
  bucket = var.bucket_name
  acl    = "public-read"

  website {
    index_document = "index.html"
    error_document = "error.html"
  }

  tags = {
    Name    = "static-website"
    Project = "iac-deploy"
  }
}

# 上传 index.html
resource "huaweicloud_obs_bucket_object" "index" {
  bucket  = huaweicloud_obs_bucket.website.bucket
  key     = "index.html"
  source  = "${path.module}/website/index.html"
  acl     = "public-read"
  content_type = "text/html"
}

# 上传 error.html
resource "huaweicloud_obs_bucket_object" "error" {
  bucket  = huaweicloud_obs_bucket.website.bucket
  key     = "error.html"
  source  = "${path.module}/website/error.html"
  acl     = "public-read"
  content_type = "text/html"
}

# CDN 加速域名
resource "huaweicloud_cdn_domain" "website" {
  name = var.cdn_domain
  type = "web"

  sources {
    origin_domain     = "${huaweicloud_obs_bucket.website.bucket}.obs-website.${var.region}.myhuaweicloud.com"
    origin_type       = "domain"
    active            = 1
    http_port         = 80
    https_port        = 443
  }

  https_settings {
    certificate_id   = var.certificate_id
    certificate_name = var.certificate_name
    https_status     = 1
    http2_status     = 1
  }

  cache_settings {
    cache_rules {
      cache_type   = "all"
      cache_time   = 300
      ignore_url_params = true
    }
  }
}

# IAM 策略：限制访问控制
resource "huaweicloud_identity_policy" "website_access" {
  name        = "static-website-access-policy"
  description = "Access control policy for static website"

  policy_document = jsonencode({
    Version = "1.1"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["obs:bucket:GetObject", "obs:bucket:ListBucket"]
        Resource = [
          "obs:*:*:bucket:${var.bucket_name}",
          "obs:*:*:object:${var.bucket_name}/*"
        ]
        Condition = {
          IpAddress = {
            "obs:SourceIp" = var.allowed_ip_ranges
          }
        }
      }
    ]
  })
}
