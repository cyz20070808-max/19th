variable "region" {
  description = "华为云区域"
  type        = string
  default     = "cn-north-4"
}

variable "bucket_name" {
  description = "OBS桶名称"
  type        = string
  default     = "iac-static-website-bucket"
}

variable "cdn_domain" {
  description = "CDN加速域名"
  type        = string
  default     = "www.example.com"
}

variable "certificate_id" {
  description = "SSL证书ID"
  type        = string
  default     = ""
}

variable "certificate_name" {
  description = "SSL证书名称"
  type        = string
  default     = ""
}

variable "allowed_ip_ranges" {
  description = "允许访问的IP范围"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
