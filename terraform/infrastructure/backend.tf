terraform {
  backend "azurerm" {
    resource_group_name  = "rg-guardrail-state"
    storage_account_name = "guardrailstate6410"
    container_name       = "tfstate"
    key                  = "guardrail-infrastructure.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }
}
