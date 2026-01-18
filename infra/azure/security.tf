resource "azurerm_network_security_rule" "demo" {
  name = "${var.project_name}-nsg-rule"
  network_security_group_name = azurerm_network_security_group.demo.name
  priority = 100
  protocol = "Tcp"
  resource_group_name = azurerm_resource_group.demo.name
  access = "Allow"
  direction = "Inbound"
  source_port_range = "*"
  destination_port_range = "50000"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}