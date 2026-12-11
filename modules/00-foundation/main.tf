# AI-103 Lab — Terraform Foundation Module

resource "azurerm_resource_group" "lab" {
  name     = "certlab-rg"
  location = var.location

  tags = {
    Lab        = "AI103"
    Module     = "00-foundation"
    Purpose    = "AI-103 certification lab foundation"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "kv_suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "azurerm_key_vault" "lab" {
  name                = "certlab-kv-${random_string.kv_suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  purge_protection_enabled = false

  tags = {
    Lab        = "AI103"
    Module     = "00-foundation"
    Purpose    = "Secure secret storage for AI lab"
    CostCenter = "CertStudy"
  }
}

resource "azurerm_log_analytics_workspace" "lab" {
  name                = "certlab-la-${random_string.kv_suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = {
    Lab        = "AI103"
    Module     = "00-foundation"
    Purpose    = "Monitoring and diagnostics for AI lab"
    CostCenter = "CertStudy"
  }
}

data "azurerm_client_config" "current" {}

variable "location" {
  description = "Azure region for lab resources"
  type        = string
  default     = "East US"
}

output "resource_group_name" {
  description = "Name of the lab resource group"
  value       = azurerm_resource_group.lab.name
}

output "key_vault_name" {
  description = "Name of the lab Key Vault"
  value       = azurerm_key_vault.lab.name
}

output "key_vault_uri" {
  description = "URI of the lab Key Vault"
  value       = azurerm_key_vault.lab.vault_uri
}

output "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.lab.name
}

output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.lab.id
}