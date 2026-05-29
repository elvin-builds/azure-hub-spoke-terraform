# ── Spoke virtual networks (one per entry in var.spokes) ─────────────
resource "azurerm_virtual_network" "spoke" {
  for_each = var.spokes

  name                = "vnet-spoke-${each.key}-${local.name_suffix}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = [each.value.address_space]
  tags                = local.common_tags
}

resource "azurerm_subnet" "spoke" {
  for_each = var.spokes

  name                 = "snet-${each.key}"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.spoke[each.key].name
  address_prefixes     = [each.value.subnet_prefix]
}

# ── Peering: hub -> spoke ────────────────────────────────────────────
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  for_each = var.spokes

  name                      = "peer-hub-to-${each.key}"
  resource_group_name       = azurerm_resource_group.this.name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.spoke[each.key].id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  # Set true once a gateway exists in the hub:
  allow_gateway_transit = false
}

# ── Peering: spoke -> hub ────────────────────────────────────────────
resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  for_each = var.spokes

  name                      = "peer-${each.key}-to-hub"
  resource_group_name       = azurerm_resource_group.this.name
  virtual_network_name      = azurerm_virtual_network.spoke[each.key].name
  remote_virtual_network_id = azurerm_virtual_network.hub.id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  use_remote_gateways          = false
}

# NOTE: spokes are intentionally NOT peered to one another.
# East-west traffic between workloads must transit the hub — this is
# the security boundary that the hub-spoke pattern exists to enforce.
