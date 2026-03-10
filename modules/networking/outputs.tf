output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "vnet_name" {
  value = azurerm_virtual_network.this.name
}

output "public_subnet_name" {
  value = azurerm_subnet.public.name
}

output "private_subnet_name" {
  value = azurerm_subnet.private.name
}

output "public_subnet_id" {
  value = azurerm_subnet.public.id
}

output "private_subnet_id" {
  value = azurerm_subnet.private.id
}

output "privatelink_subnet_id" {
  value = azurerm_subnet.privatelink.id
}

output "public_nsg_id" {
  value = azurerm_network_security_group.public.id
}

output "private_nsg_id" {
  value = azurerm_network_security_group.private.id
}

output "private_endpoint_ip" {
  description = "Private IP of the Databricks backend private endpoint"
  value       = azurerm_private_endpoint.databricks_backend.private_service_connection[0].private_ip_address
}
