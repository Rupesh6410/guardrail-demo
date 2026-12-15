# User-Assigned Managed Identity for AKS
resource "azurerm_user_assigned_identity" "aks" {
  name                = "id-guardrail-aks"
  location            = azurerm_resource_group.platform.location
  resource_group_name = azurerm_resource_group.platform.name

  tags = {
    project     = "guardrail"
    environment = "development"
  }
}

# Grant AKS identity permission to manage the Kubernetes subnet
resource "azurerm_role_assignment" "aks_network" {
  scope                = azurerm_subnet.kubernetes.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks.principal_id
}


resource "azurerm_kubernetes_cluster" "guardrail" {
  name                = "aks-guardrail"
  location            = azurerm_resource_group.platform.location
  resource_group_name = azurerm_resource_group.platform.name

  dns_prefix         = "guardrail-aks-6410"
  kubernetes_version = "1.37.2"
  sku_tier           = "Free"

  # User-Assigned Managed Identity
  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.aks.id
    ]
  }

  # System Node Pool
  default_node_pool {
    name       = "system"
    node_count = 2
    vm_size    = "Standard_D2s_v3"

    type           = "VirtualMachineScaleSets"
    vnet_subnet_id = azurerm_subnet.kubernetes.id

    os_sku = "Ubuntu"
    upgrade_settings {
      max_surge = "10%"
    }
  }

  # Azure CNI Overlay Networking
  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"

    pod_cidr       = "10.244.0.0/16"
    service_cidr   = "10.1.0.0/16"
    dns_service_ip = "10.1.0.10"

    load_balancer_sku = "standard"
  }

  # Kubernetes RBAC
  role_based_access_control_enabled = true

  # OIDC and Workload Identity
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  tags = {
    project     = "guardrail"
    environment = "development"
    managed_by  = "terraform"
  }

  # Wait for subnet permissions before creating AKS
  depends_on = [
    azurerm_role_assignment.aks_network
  ]
}
