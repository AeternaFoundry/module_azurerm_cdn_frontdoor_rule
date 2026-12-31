variable "cdn_frontdoor_rules" {
  description = <<EOT
Map of cdn_frontdoor_rules, attributes below
Required:
    - cdn_frontdoor_rule_set_id
    - name
    - order
    - actions (block):
        - modify_request_header (optional, block):
            - header_name (required)
            - header_value (optional)
            - operator (required)
        - modify_response_header (optional, block):
            - header_name (required)
            - header_value (optional)
            - operator (required)
        - route_configuration_override (optional, block):
            - caching (required, block):
                - behaviour (required)
                - compression_enabled (optional)
                - duration (optional)
                - query_string_behaviour (optional)
                - query_string_parameters (optional)
            - origin_group (optional, block):
                - cdn_frontdoor_origin_group_id (required)
                - forwarding_protocol (required)
        - url_redirect (optional, block):
            - destination_fragment (optional)
            - destination_host_name (optional)
            - destination_path (optional)
            - query_string (optional)
            - redirect_protocol (optional)
            - redirect_type (required)
        - url_rewrite (optional, block):
            - destination_path (required)
            - preserve_unmatched_path_enabled (optional)
            - source_pattern (required)
Optional:
    - behaviour_on_match
    - conditions (block):
        - client_port (optional, block):
            - operator (required)
            - values (optional)
        - device_type (optional, block):
            - operator (required)
            - values (required)
        - host_name (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - http_version (optional, block):
            - operator (required)
            - values (required)
        - post_argument (optional, block):
            - name (required)
            - operator (required)
            - transforms (optional)
            - values (optional)
        - query_string (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - remote_address (optional, block):
            - operator (required)
            - values (required)
        - request_body (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_cookies (optional, block):
            - name (required)
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_file_extension (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_filename (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_header (optional, block):
            - name (required)
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_method (optional, block):
            - operator (required)
            - values (required)
        - request_path (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - request_scheme (optional, block):
            - operator (required)
            - values (required)
        - request_url (optional, block):
            - operator (required)
            - transforms (optional)
            - values (optional)
        - server_port (optional, block):
            - operator (required)
            - values (optional)
        - socket_address (optional, block):
            - operator (required)
            - values (required)
        - ssl_protocol (optional, block):
            - operator (required)
            - values (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cdn_frontdoor_rule_set_id = string
    name                      = string
    order                     = number
    behaviour_on_match        = optional(string)
    actions = object({
      modify_request_header = optional(list(object({
        header_name  = string
        header_value = optional(string)
        operator     = string
      })))
      modify_response_header = optional(list(object({
        header_name  = string
        header_value = optional(string)
        operator     = string
      })))
      route_configuration_override = optional(object({
        caching = object({
          behaviour               = string
          compression_enabled     = optional(bool)
          duration                = optional(string)
          query_string_behaviour  = optional(string)
          query_string_parameters = optional(list(string))
        })
        origin_group = optional(object({
          cdn_frontdoor_origin_group_id = string
          forwarding_protocol           = string
        }))
      }))
      url_redirect = optional(object({
        destination_fragment  = optional(string)
        destination_host_name = optional(string)
        destination_path      = optional(string)
        query_string          = optional(string)
        redirect_protocol     = optional(string)
        redirect_type         = string
      }))
      url_rewrite = optional(object({
        destination_path                = string
        preserve_unmatched_path_enabled = optional(bool)
        source_pattern                  = string
      }))
    })
    conditions = optional(object({
      client_port = optional(list(object({
        operator = string
        values   = optional(list(string))
      })))
      device_type = optional(list(object({
        operator = string
        values   = list(string)
      })))
      host_name = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      http_version = optional(list(object({
        operator = string
        values   = set(string)
      })))
      post_argument = optional(list(object({
        name       = string
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      query_string = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      remote_address = optional(list(object({
        operator = string
        values   = list(string)
      })))
      request_body = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_cookies = optional(list(object({
        name       = string
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_file_extension = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_filename = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_header = optional(list(object({
        name       = string
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_method = optional(list(object({
        operator = string
        values   = set(string)
      })))
      request_path = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      request_scheme = optional(list(object({
        operator = string
        values   = list(string)
      })))
      request_url = optional(list(object({
        operator   = string
        transforms = optional(set(string))
        values     = optional(list(string))
      })))
      server_port = optional(list(object({
        operator = string
        values   = optional(set(string))
      })))
      socket_address = optional(list(object({
        operator = string
        values   = list(string)
      })))
      ssl_protocol = optional(list(object({
        operator = string
        values   = set(string)
      })))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        can(regex("^[a-zA-Z][\\da-zA-Z]{0,259}$", v.name))
      )
    ])
    error_message = "must be between 1 and 260 characters in length, begin with a letter and may contain only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cdn_frontdoor_rule_set_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.behaviour_on_match == null || (contains(["Continue", "Stop"], v.behaviour_on_match))
      )
    ])
    error_message = "must be one of: \"Continue\", \"Stop\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.order >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (contains(["Found", "Moved", "PermanentRedirect", "TemporaryRedirect"], v.actions.url_redirect.redirect_type))
      )
    ])
    error_message = "must be one of: \"Found\", \"Moved\", \"PermanentRedirect\", \"TemporaryRedirect\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (v.actions.url_redirect.redirect_protocol == null || (contains(["Http", "Https", "MatchRequest"], v.actions.url_redirect.redirect_protocol)))
      )
    ])
    error_message = "must be one of: \"Http\", \"Https\", \"MatchRequest\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (v.actions.url_redirect.destination_path == null || (anytrue([for p in ["/"] : startswith(v.actions.url_redirect.destination_path, p)])))
      )
    ])
    error_message = "must start with one of the allowed prefixes"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (v.actions.url_redirect.destination_host_name == null || (length(v.actions.url_redirect.destination_host_name) >= 1 && length(v.actions.url_redirect.destination_host_name) <= 2048))
      )
    ])
    error_message = "must be between 1 and 2048 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (v.actions.url_redirect.query_string == null || ((length(v.actions.url_redirect.query_string) > 0) && (!can(regex("^\\?", v.actions.url_redirect.query_string))) && (length(v.actions.url_redirect.query_string) >= 1 && length(v.actions.url_redirect.query_string) <= 2048)))
      )
    ])
    error_message = "all of: must not be empty; must not start with the '?' character, it will be automatically added by Frontdoor; must be between 1 and 2048 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_redirect == null || (v.actions.url_redirect.destination_fragment == null || ((length(v.actions.url_redirect.destination_fragment) >= 1 && length(v.actions.url_redirect.destination_fragment) <= 1024)))
      )
    ])
    error_message = "all of: must be between 1 and 1024 characters (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_rewrite == null || (anytrue([for p in ["/"] : startswith(v.actions.url_rewrite.source_pattern, p)]))
      )
    ])
    error_message = "must start with one of the allowed prefixes"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.url_rewrite == null || (anytrue([for p in ["/"] : startswith(v.actions.url_rewrite.destination_path, p)]))
      )
    ])
    error_message = "must start with one of the allowed prefixes"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_request_header == null || alltrue([for item in v.actions.modify_request_header : (contains(["Append", "Delete", "Overwrite"], item.operator))])
      )
    ])
    error_message = "must be one of: \"Append\", \"Delete\", \"Overwrite\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_request_header == null || alltrue([for item in v.actions.modify_request_header : (length(item.header_name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_request_header == null || alltrue([for item in v.actions.modify_request_header : (item.header_value == null || (length(item.header_value) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_response_header == null || alltrue([for item in v.actions.modify_response_header : (contains(["Append", "Delete", "Overwrite"], item.operator))])
      )
    ])
    error_message = "must be one of: \"Append\", \"Delete\", \"Overwrite\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_response_header == null || alltrue([for item in v.actions.modify_response_header : (length(item.header_name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.modify_response_header == null || alltrue([for item in v.actions.modify_response_header : (item.header_value == null || (length(item.header_value) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.route_configuration_override == null || (v.actions.route_configuration_override.origin_group == null || (can(regex("^(/[^/]+/[^/]+)+$", v.actions.route_configuration_override.origin_group.cdn_frontdoor_origin_group_id))))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.route_configuration_override == null || (v.actions.route_configuration_override.origin_group == null || (contains(["HttpOnly", "HttpsOnly", "MatchRequest"], v.actions.route_configuration_override.origin_group.forwarding_protocol)))
      )
    ])
    error_message = "must be one of: \"HttpOnly\", \"HttpsOnly\", \"MatchRequest\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.route_configuration_override == null || (contains(["HonorOrigin", "OverrideAlways", "OverrideIfOriginMissing", "Disabled"], v.actions.route_configuration_override.caching.behaviour))
      )
    ])
    error_message = "must be one of: \"HonorOrigin\", \"OverrideAlways\", \"OverrideIfOriginMissing\", \"Disabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.actions.route_configuration_override == null || (v.actions.route_configuration_override.caching.query_string_behaviour == null || (contains(["IgnoreQueryString", "IgnoreSpecifiedQueryStrings", "IncludeSpecifiedQueryStrings", "UseQueryString"], v.actions.route_configuration_override.caching.query_string_behaviour)))
      )
    ])
    error_message = "must be one of: \"IgnoreQueryString\", \"IgnoreSpecifiedQueryStrings\", \"IncludeSpecifiedQueryStrings\", \"UseQueryString\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.remote_address == null || alltrue([for item in v.conditions.remote_address : (alltrue([for x in item.values : length(x) > 0]))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_method == null || alltrue([for item in v.conditions.request_method : (alltrue([for x in item.values : contains(["DELETE", "GET", "HEAD", "OPTIONS", "POST", "PUT", "TRACE"], x)]))]))
      )
    ])
    error_message = "must be one of: \"DELETE\", \"GET\", \"HEAD\", \"OPTIONS\", \"POST\", \"PUT\", \"TRACE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.query_string == null || alltrue([for item in v.conditions.query_string : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.query_string == null || alltrue([for item in v.conditions.query_string : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.post_argument == null || alltrue([for item in v.conditions.post_argument : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.post_argument == null || alltrue([for item in v.conditions.post_argument : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.post_argument == null || alltrue([for item in v.conditions.post_argument : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_url == null || alltrue([for item in v.conditions.request_url : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_url == null || alltrue([for item in v.conditions.request_url : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_header == null || alltrue([for item in v.conditions.request_header : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_header == null || alltrue([for item in v.conditions.request_header : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_header == null || alltrue([for item in v.conditions.request_header : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_body == null || alltrue([for item in v.conditions.request_body : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_body == null || alltrue([for item in v.conditions.request_body : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_scheme == null || alltrue([for item in v.conditions.request_scheme : (alltrue([for x in item.values : contains(["HTTP", "HTTPS"], x)]))]))
      )
    ])
    error_message = "must be one of: \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_path == null || alltrue([for item in v.conditions.request_path : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_path == null || alltrue([for item in v.conditions.request_path : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_file_extension == null || alltrue([for item in v.conditions.request_file_extension : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_file_extension == null || alltrue([for item in v.conditions.request_file_extension : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_filename == null || alltrue([for item in v.conditions.request_filename : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_filename == null || alltrue([for item in v.conditions.request_filename : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.http_version == null || alltrue([for item in v.conditions.http_version : (alltrue([for x in item.values : contains(["2.0", "1.1", "1.0", "0.9"], x)]))]))
      )
    ])
    error_message = "must be one of: \"2.0\", \"1.1\", \"1.0\", \"0.9\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_cookies == null || alltrue([for item in v.conditions.request_cookies : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_cookies == null || alltrue([for item in v.conditions.request_cookies : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.request_cookies == null || alltrue([for item in v.conditions.request_cookies : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.device_type == null || alltrue([for item in v.conditions.device_type : (alltrue([for x in item.values : contains(["Desktop", "Mobile"], x)]))]))
      )
    ])
    error_message = "must be one of: \"Desktop\", \"Mobile\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.client_port == null || alltrue([for item in v.conditions.client_port : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.server_port == null || alltrue([for item in v.conditions.server_port : (item.values == null || (alltrue([for x in item.values : contains(["80", "443"], x)])))]))
      )
    ])
    error_message = "must be one of: \"80\", \"443\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.host_name == null || alltrue([for item in v.conditions.host_name : (item.values == null || (alltrue([for x in item.values : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.host_name == null || alltrue([for item in v.conditions.host_name : (item.transforms == null || (alltrue([for x in item.transforms : contains(["Lowercase", "RemoveNulls", "Trim", "UrlDecode", "UrlEncode", "Uppercase"], x)])))]))
      )
    ])
    error_message = "must be one of: \"Lowercase\", \"RemoveNulls\", \"Trim\", \"UrlDecode\", \"UrlEncode\", \"Uppercase\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rules : (
        v.conditions == null || (v.conditions.ssl_protocol == null || alltrue([for item in v.conditions.ssl_protocol : (alltrue([for x in item.values : contains(["TLSv1", "TLSv1.1", "TLSv1.2"], x)]))]))
      )
    ])
    error_message = "must be one of: \"TLSv1\", \"TLSv1.1\", \"TLSv1.2\""
  }
  # Note: 21 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

