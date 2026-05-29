variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "West Europe"
}

variable "project" {
  description = "Short project name, used in resource naming."
  type        = string
  default     = "hubspoke"
}

variable "environment" {
  description = "Environment tag (e.g. lab, dev, prod)."
  type        = string
  default     = "lab"
}

variable "tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default = {
    project   = "azure-hub-spoke"
    managedby = "terraform"
    owner     = "elvin"
  }
}

# ── Address spaces ───────────────────────────────────────────────────
variable "hub_address_space" {
  type    = string
  default = "10.0.0.0/16"
}

variable "spokes" {
  description = "Map of spoke networks to create."
  type = map(object({
    address_space = string
    subnet_prefix = string
  }))
  default = {
    app = {
      address_space = "10.1.0.0/16"
      subnet_prefix = "10.1.1.0/24"
    }
    data = {
      address_space = "10.2.0.0/16"
      subnet_prefix = "10.2.1.0/24"
    }
  }
}

# ── COST TOGGLES — all default OFF so the lab is ~free at rest ────────
variable "enable_bastion" {
  description = "Deploy Azure Bastion (~€110/mo). Turn on only for a demo."
  type        = bool
  default     = false
}

variable "enable_firewall" {
  description = "Deploy Azure Firewall (~€800+/mo). Turn on only for a demo."
  type        = bool
  default     = false
}
