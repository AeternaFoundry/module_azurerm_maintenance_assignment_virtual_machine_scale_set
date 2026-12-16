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
  validation {
    condition = alltrue([
      for k, v in var.maintenance_assignment_virtual_machine_scale_sets : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.maintenance_assignment_virtual_machine_scale_sets : (
        can(regex("^(/[^/]+/[^/]+)+$", v.maintenance_configuration_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.maintenance_assignment_virtual_machine_scale_sets : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_scale_set_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

