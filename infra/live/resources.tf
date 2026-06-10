resource "cloudflare_pages_project" "trueteck-net" {
  account_id        = var.CLOUDFLARE_ACCOUNT_ID
  name              = "trueteck-net"
  production_branch = "prod"
}

resource "cloudflare_pages_domain" "trueteck-net" {
  account_id   = var.CLOUDFLARE_ACCOUNT_ID
  project_name = cloudflare_pages_project.trueteck-net.name
  name         = "trueteck.net"
}

resource "cloudflare_dns_record" "trueteck-net" {
  zone_id = var.CLOUDFLARE_ZONE_ID
  name    = cloudflare_pages_domain.trueteck-net.name
  type    = "CNAME"
  content = "${cloudflare_pages_project.trueteck-net.name}.pages.dev"
  proxied = true
  ttl     = 1
}

resource "cloudflare_dns_record" "www-trueteck-net" {
  zone_id = var.CLOUDFLARE_ZONE_ID
  name    = "www"
  type    = "CNAME"
  content = "${cloudflare_pages_project.trueteck-net.name}.pages.dev"
  proxied = true
  ttl     = 1
}

# https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/zero_trust_access_application
resource "cloudflare_zero_trust_access_application" "trueteck-net" {
  account_id                 = var.CLOUDFLARE_ACCOUNT_ID
  type                       = "self_hosted"
  name                       = cloudflare_pages_project.trueteck-net.name
  domain                     = "*.${cloudflare_pages_project.trueteck-net.name}.pages.dev"
  session_duration           = "6h"
  allowed_idps               = ["39090527-0dca-48b5-96d4-f5bb8a988ade"]
  auto_redirect_to_identity  = false
  app_launcher_visible       = true
  http_only_cookie_attribute = true
  enable_binding_cookie      = false
  options_preflight_bypass   = false

  policies = [
    {
      name     = "trueteck-net"
      decision = "allow"
      include = [
        {
          email_domain = {
            domain = "@trueteck.net"
          }
        }
      ]
    }
  ]
}

resource "cloudflare_list" "trueteck-net-redirects" {
  account_id  = var.CLOUDFLARE_ACCOUNT_ID
  name        = "trueteck_net_redirects"
  kind        = "redirect"

  items = [
    {
      redirect = {
        source_url  = "${cloudflare_pages_project.trueteck-net.name}.pages.dev/"
        target_url  = "https://${cloudflare_pages_domain.trueteck-net.name}"
        status_code = 301

        include_subdomains    = false
        subpath_matching      = true
        preserve_suffix       = true
        preserve_query_string = true
      }
    },
    {
      redirect = {
        source_url  = "www.trueteck.net/"
        target_url  = "https://${cloudflare_pages_domain.trueteck-net.name}"
        status_code = 301

        include_subdomains    = false
        subpath_matching      = true
        preserve_suffix       = true
        preserve_query_string = true
      }
    }
  ]
}

resource "cloudflare_ruleset" "trueteck-net-bulk-redirects" {
  account_id  = var.CLOUDFLARE_ACCOUNT_ID
  name        = "trueteck-net-bulk-redirects"
  kind        = "root"
  phase       = "http_request_redirect"

  rules = [
    {
      action = "redirect"
      action_parameters = {
        from_list = {
          key  = "http.request.full_uri"
          name = cloudflare_list.trueteck-net-redirects.name
        }
      }
      expression  = "true"
      enabled     = true
    }
  ]
}
