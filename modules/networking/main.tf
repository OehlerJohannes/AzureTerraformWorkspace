# -------------------------------------------------------------------
# VNet
# -------------------------------------------------------------------
resource "azurerm_virtual_network" "this" {
  name                = "vnet-${var.workspace_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = [var.vnet_address_space]
  tags                = var.tags
}

# -------------------------------------------------------------------
# NSGs (required by Databricks VNet injection)
# -------------------------------------------------------------------
resource "azurerm_network_security_group" "public" {
  name                = "nsg-${var.workspace_name}-public"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_network_security_group" "private" {
  name                = "nsg-${var.workspace_name}-private"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# -------------------------------------------------------------------
# Subnets
# -------------------------------------------------------------------

# Databricks public subnet (cluster nodes — outbound)
resource "azurerm_subnet" "public" {
  name                 = "snet-databricks-public"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.public_subnet_address_prefix]

  delegation {
    name = "databricks-delegation"
    service_delegation {
      name = "Microsoft.Databricks/workspaces"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
        "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
        "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action",
      ]
    }
  }
}

resource "azurerm_subnet_network_security_group_association" "public" {
  subnet_id                 = azurerm_subnet.public.id
  network_security_group_id = azurerm_network_security_group.public.id
}

# Databricks private subnet (cluster nodes — inbound)
resource "azurerm_subnet" "private" {
  name                 = "snet-databricks-private"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.private_subnet_address_prefix]

  delegation {
    name = "databricks-delegation"
    service_delegation {
      name = "Microsoft.Databricks/workspaces"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
        "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
        "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action",
      ]
    }
  }
}

resource "azurerm_subnet_network_security_group_association" "private" {
  subnet_id                 = azurerm_subnet.private.id
  network_security_group_id = azurerm_network_security_group.private.id
}

# Private endpoints subnet (no delegation, network policies disabled)
resource "azurerm_subnet" "privatelink" {
  name                 = "snet-privatelink"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.privatelink_subnet_address_prefix]

  private_endpoint_network_policies = "Disabled"
}

# -------------------------------------------------------------------
# Private Endpoint — Databricks backend (databricks_ui_api)
# -------------------------------------------------------------------
resource "azurerm_private_endpoint" "databricks_backend" {
  name                = "pe-${var.workspace_name}-backend"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = azurerm_subnet.privatelink.id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-${var.workspace_name}-backend"
    private_connection_resource_id = var.databricks_workspace_id
    is_manual_connection           = false
    subresource_names              = ["databricks_ui_api"]
  }

  private_dns_zone_group {
    name                 = "dns-group-databricks"
    private_dns_zone_ids = [azurerm_private_dns_zone.databricks.id]
  }
}

# -------------------------------------------------------------------
# Private DNS Zone — privatelink.azuredatabricks.net
# -------------------------------------------------------------------
resource "azurerm_private_dns_zone" "databricks" {
  name                = "privatelink.azuredatabricks.net"
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "databricks" {
  name                  = "dns-link-${var.workspace_name}"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.databricks.name
  virtual_network_id    = azurerm_virtual_network.this.id
  registration_enabled  = false
  tags                  = var.tags
}
