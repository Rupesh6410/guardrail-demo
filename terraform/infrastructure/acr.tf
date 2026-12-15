# Azure Container Registry
resource "azurerm_container_registry" "guardrail" {
  name                = "guardrailacr6410"
  resource_group_name = azurerm_resource_group.platform.name
  location            = azurerm_resource_group.platform.location

  sku           = "Basic"
  admin_enabled = false

  tags = {
    project     = "guardrail"
    environment = "development"
    managed_by  = "terraform"
  }
}

# Allow AKS kubelet identity to pull images from ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.guardrail.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.guardrail.kubelet_identity[0].object_id
}
