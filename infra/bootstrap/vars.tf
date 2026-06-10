variable "CLOUDFLARE_ACCOUNT_ID" {
  type = string
}

variable "CLOUDFLARE_ZONE_ID" {
  type = string
}

variable "cloudflare_user_api_token" {
  type = string
  sensitive = true
}
