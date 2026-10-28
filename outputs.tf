output "website_endpoint" {
  description = "静态网站访问地址"
  value       = "https://${huaweicloud_obs_bucket.website.bucket}.obs-website.${var.region}.myhuaweicloud.com"
}

output "cdn_domain_url" {
  description = "CDN加速域名"
  value       = "https://${var.cdn_domain}"
}

output "bucket_name" {
  description = "OBS桶名称"
  value       = huaweicloud_obs_bucket.website.bucket
}
