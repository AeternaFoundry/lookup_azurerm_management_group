variable "management_group_lookup" {
  description = <<EOT
Map of management_group_lookup, attributes below
Optional:
    - display_name
    - name
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    display_name = optional(string)
    name         = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.management_group_lookup : (
        v.name == null || (can(regex("^[a-zA-Z0-9_().-]{1,90}$", v.name)))
      )
    ])
    error_message = "[from validate.ManagementGroupName: must match ^[a-zA-Z0-9_().-]{1,90}$]"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

