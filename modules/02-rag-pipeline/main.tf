# AI-103 Lab — RAG Pipeline Module

resource "azurerm_search_service" "lab" {
  name                = "certlab-search-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  sku                 = "basic"
  partition_count     = 1
  replica_count       = 1

  tags = {
    Lab        = "AI103"
    Module     = "02-rag-pipeline"
    Purpose    = "Vector and hybrid search for RAG"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "azurerm_storage_account" "lab" {
  name                     = "certlabstorage${random_string.suffix.result}"
  location                 = azurerm_resource_group.lab.location
  resource_group_name      = azurerm_resource_group.lab.name
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Lab        = "AI103"
    Module     = "02-rag-pipeline"
    Purpose    = "Document storage for RAG indexing"
    CostCenter = "CertStudy"
  }
}

resource "azurerm_storage_container" "documents" {
  name                  = "documents"
  storage_account_name  = azurerm_storage_account.lab.name
  container_access_type = "private"
}

output "search_service_name" {
  description = "AI Search service name"
  value       = azurerm_search_service.lab.name
}

output "search_service_endpoint" {
  description = "AI Search service endpoint"
  value       = "https://${azurerm_search_service.lab.name}.search.windows.net"
}

output "search_service_key" {
  description = "AI Search admin key"
  value       = azurerm_search_service.lab.primary_key
  sensitive   = true
}

output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.lab.name
}

output "storage_account_key" {
  description = "Storage account key"
  value       = azurerm_storage_account.lab.primary_access_key
  sensitive   = true
}