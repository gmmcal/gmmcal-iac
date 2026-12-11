include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "git::https://www.github.com/gmmcal/gmmcal-iac-modules.git//modules/cloudflare/dns?ref=v0.3.12"
}

inputs = {
  allow_overwrite = true
  items = [
    {
      type     = "MX"
      name     = "gustavocunha.dev"
      content  = "aspmx.l.google.com"
      proxied  = false
      priority = 1
      ttl      = 1
    },
    {
      type     = "MX"
      name     = "gustavocunha.dev"
      content  = "aspmx2.googlemail.com"
      proxied  = false
      priority = 10
      ttl      = 1
    },
    {
      type     = "MX"
      name     = "gustavocunha.dev"
      content  = "aspmx3.googlemail.com"
      proxied  = false
      priority = 10
      ttl      = 1
    },
    {
      type     = "MX"
      name     = "gustavocunha.dev"
      content  = "alt1.aspmx.l.google.com"
      proxied  = false
      priority = 5
      ttl      = 1
    },
    {
      type     = "MX"
      name     = "gustavocunha.dev"
      content  = "alt2.aspmx.l.google.com"
      proxied  = false
      priority = 5
      ttl      = 1
    },
  ]
}
