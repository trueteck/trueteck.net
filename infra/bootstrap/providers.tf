terraform {
  required_version = ">= 1.15.5"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.19.1"
    }
    github = {
      source  = "integrations/github"
      version = "~> 6.12"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_user_api_token
}

provider "github" {
  owner = "trueteck"
}
