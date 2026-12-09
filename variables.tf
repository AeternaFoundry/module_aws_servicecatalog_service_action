variable "servicecatalog_service_actions" {
  description = <<EOT
Map of servicecatalog_service_actions, attributes below
Required:
    - name
    - definition (block):
        - assume_role (optional)
        - name (required)
        - parameters (optional)
        - type (optional)
        - version (required)
Optional:
    - accept_language
    - description
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name            = string
    accept_language = optional(string)
    description     = optional(string)
    region          = optional(string)
    definition = object({
      assume_role = optional(string)
      name        = string
      parameters  = optional(string)
      type        = optional(string)
      version     = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_service_actions : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

