terraform {
  required_version = ">= 1.15.5"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.19.1"
    }
  }

  backend "s3" {
    endpoints = {
      s3 = "https://7be9ca99bcdc189de050a1292f94223f.r2.cloudflarestorage.com"
    }
    region                      = "auto"
    bucket                      = "trueteck-net-infra"
    key                         = "terraform.tfstate"
    encrypt                     = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    use_path_style              = true
  }
}

provider "cloudflare" {
  # api_token = var.CLOUDFLARE_API_TOKEN
}
