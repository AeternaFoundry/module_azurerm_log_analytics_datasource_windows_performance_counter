variable "log_analytics_datasource_windows_performance_counters" {
  description = <<EOT
Map of log_analytics_datasource_windows_performance_counters, attributes below
Required:
    - counter_name
    - instance_name
    - interval_seconds
    - name
    - object_name
    - resource_group_name
    - workspace_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    counter_name        = string
    instance_name       = string
    interval_seconds    = number
    name                = string
    object_name         = string
    resource_group_name = string
    workspace_name      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.workspace_name))) && (length(v.workspace_name) >= 4 && length(v.workspace_name) <= 63)
      )
    ])
    error_message = "all of: can only contain alphabet, number, and '-' character, and cannot use '-' as the start and end of the name; must be between 4 and 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.counter_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.instance_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        v.interval_seconds >= 10 && v.interval_seconds <= 2147483647
      )
    ])
    error_message = "must be between 10 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_datasource_windows_performance_counters : (
        length(v.object_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

