variable "redis_firewall_rules" {
  description = <<EOT
Map of redis_firewall_rules, attributes below
Required:
    - end_ip
    - name
    - redis_cache_name
    - resource_group_name
    - start_ip
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    end_ip              = string
    name                = string
    redis_cache_name    = string
    resource_group_name = string
    start_ip            = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        can(regex("^\\w+$", v.name))
      )
    ])
    error_message = "[from validate.FirewallRuleName: must match ^\\w+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        (length(v.start_ip) > 0)
      )
    ])
    error_message = "all of: must not be empty (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_firewall_rules : (
        (length(v.end_ip) > 0)
      )
    ])
    error_message = "all of: must not be empty (1 further check(s) enforced by the provider, not mirrored here)"
  }
}

