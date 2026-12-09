variable "dev_center_attached_network_lookup" {
  description = <<EOT
Map of dev_center_attached_network_lookup, attributes below
Required:
    - dev_center_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    dev_center_id = string
    name          = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dev_center_attached_network_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

