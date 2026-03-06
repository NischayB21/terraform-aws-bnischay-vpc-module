variable "vpc_config" {
  description = "To get the CIDR and Name of VPC from user"
  type = object({
    cidr_block = string
    name       = string
  })
  validation {
    condition     = can(cidrnetmask(var.vpc_config.cidr_block))
    error_message = "The CIDR block must be a valid CIDR notation ${var.vpc_config.cidr_block}."
  }
}

variable "subnet_config" {
  description = "Get the Values of CIDR and Avalability Zones"
  type = map(object({
    cidr_block = string
    az         = string
    public     = optional(bool, false)
  }))
  validation {
    condition     = alltrue([for config in var.subnet_config : can(cidrnetmask(config.cidr_block))])
    error_message = "The CIDR block must be a valid CIDR notation"
  }
}
