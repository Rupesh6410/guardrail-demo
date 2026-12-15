variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for Terraform state"
  type        = string
  default     = "rg-guardrail-state"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "Central India"
}
variable "storage_account_name" {
  description = "Globally unique Azure Storage Account name"
  type        = string
}
