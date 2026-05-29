output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "hub_vnet_id" {
  value = azurerm_virtual_network.hub.id
}

output "spoke_vnet_ids" {
  value = { for k, v in azurerm_virtual_network.spoke : k => v.id }
}

output "spoke_subnet_ids" {
  value = { for k, v in azurerm_subnet.spoke : k => v.id }
}

output "bastion_enabled" {
  value = var.enable_bastion
}

output "firewall_enabled" {
  value = var.enable_firewall
}
