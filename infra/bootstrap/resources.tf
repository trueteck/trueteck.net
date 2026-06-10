resource "github_repository" "trueteck-net" {
  name                   = "trueteck.net"
  description            = "True Teck Website"
  homepage_url           = "https://trueteck.net"
  visibility             = "public"
  has_issues             = false
  has_discussions        = false
  has_projects           = false
  has_wiki               = false
  delete_branch_on_merge = true
  archive_on_destroy     = true
}

resource "cloudflare_account_token" "terraform" {
  account_id = var.CLOUDFLARE_ACCOUNT_ID
  name = "terraform"

  policies = [
    {
      effect = "allow"

      permission_groups = [
        {
          # Pages Write
          id = "8d28297797f24fb8a0c332fe0866ec89"
        },
        {
          # R2 Write
          id = "bf7481a1826f439697cb59a20b22293e"
        },
        {
          # Account Rulesets Write
          id = "56907406c3d548ed902070ec4df0e328"
        },
        {
          # Account Rule Lists Write
          id = "2edbf20661fd4661b0fe10e9e12f485c"
        },
        {
          # Access: Apps and Policies Write
          id = "1e13c5124ca64b72b1969a67e8829049"
        }
      ]

      resources = jsonencode({
        "com.cloudflare.api.account.${var.CLOUDFLARE_ACCOUNT_ID}" = "*"
      })
    },
    {
      effect = "allow"

      permission_groups = [
        {
          # DNS Write
          id = "4755a26eedb94da69e1066d98aa820be"
        }
      ]

      resources = jsonencode({
        "com.cloudflare.api.account.zone.${var.CLOUDFLARE_ZONE_ID}" = "*"
      })
    }
  ]
}

output "cloudflare_terraform_api_token" {
  value     = cloudflare_account_token.terraform.value
  sensitive = true
}

resource "cloudflare_r2_bucket" "trueteck-net-infra" {
  account_id    = var.CLOUDFLARE_ACCOUNT_ID
  name          = "trueteck-net-infra"
  location      = "apac"
  storage_class = "Standard"
}
