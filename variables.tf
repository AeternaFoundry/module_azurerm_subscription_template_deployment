variable "subscription_template_deployments" {
  description = <<EOT
Map of subscription_template_deployments, attributes below
Required:
    - location
    - name
Optional:
    - debug_level
    - parameters_content
    - tags
    - template_content
    - template_spec_version_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                 = string
    name                     = string
    debug_level              = optional(string)
    parameters_content       = optional(string)
    tags                     = optional(map(string))
    template_content         = optional(string)
    template_spec_version_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.subscription_template_deployments : (
        can(regex("^([a-zA-Z0-9-._\\(\\)]){1,}?$", v.name))
      )
    ])
    error_message = "[from validate.TemplateDeploymentName: must match ^([a-zA-Z0-9-._\\(\\)]){1,}?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.subscription_template_deployments : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.subscription_template_deployments : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

