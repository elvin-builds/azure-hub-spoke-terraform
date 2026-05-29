locals {
  # Consistent naming convention: <type>-<project>-<env>
  name_suffix = "${var.project}-${var.environment}"

  common_tags = merge(var.tags, {
    environment = var.environment
  })
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.name_suffix}"
  location = var.location
  tags     = local.common_tags
}
