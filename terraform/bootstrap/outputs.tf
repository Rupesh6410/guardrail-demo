output "resource_group_name" {
  value = azurerm_resource_group.state.name
}

output "resource_group_location" {
  value = azurerm_resource_group.state.location
}
output "storage_account_name" {
  value = azurerm_storage_account.terraform_state.name
}

output "storage_container_name" {
  value = azurerm_storage_container.terraform_state.name
}
