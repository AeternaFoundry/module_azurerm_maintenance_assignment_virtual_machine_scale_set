variable "maintenance_assignment_virtual_machine_scale_sets" {
  description = <<EOT
Map of maintenance_assignment_virtual_machine_scale_sets, attributes below
Required:
    - location
    - maintenance_configuration_id
    - virtual_machine_scale_set_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    location                     = string
    maintenance_configuration_id = string
    virtual_machine_scale_set_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

