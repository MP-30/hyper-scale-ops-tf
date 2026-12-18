variable "name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "subnets" {
  type = map(object({
    az = string
    cidr = string
    tier = string
  }))

  validation {
    condition = alltrue([
    for subnet in values(var.subnets):
    contains(["public", "private", "database"], subnet.tier)
    ])
    error_message = "Each subnet tier must be public, private, or databse."
  }
}

variable "nat_public_subnet" {
  description = "Key of the public subnet that hosts the NAT gateway. Null disables NAT."
  type = string
  default = null

  validation {
    condition = (
            var.nat_public_subnet == null ||
                    try(var.subnets[var.nat_public_subnet].tier == "public", false)
    )
    error_message = "nat_public_subnet must name a public subnet."
  }
}