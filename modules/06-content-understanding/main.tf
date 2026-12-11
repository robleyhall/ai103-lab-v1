# AI-103 Lab — Content Understanding Module

resource "azurerm_cognitive_account" "content" {
  name                = "certlab-content-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "ContentUnderstanding"
  sku_name            = "S0"

  tags = {
    Lab        = "AI103"
    Module     = "06-content-understanding"
    Purpose    = "Document processing, OCR, and field extraction"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Storage for documents to process
resource "azurerm_storage_account" "content" {
  name                     = "certlabcontent${random_string.suffix.result}"
  location                 = azurerm_resource_group.lab.location
  resource_group_name      = azurerm_resource_group.lab.name
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Lab        = "AI103"
    Module     = "06-content-understanding"
    Purpose    = "Document storage for content processing"
    CostCenter = "CertStudy"
  }
}

resource "azurerm_storage_container" "documents" {
  name                  = "input-documents"
  storage_account_name  = azurerm_storage_account.content.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "results" {
  name                  = "processed-results"
  storage_account_name  = azurerm_storage_account.content.name
  container_access_type = "private"
}

output "content_service_name" {
  description = "Content Understanding service name"
  value       = azurerm_cognitive_account.content.name
}

output "content_service_endpoint" {
  description = "Content Understanding service endpoint"
  value       = azurerm_cognitive_account.content.endpoint
}

output "content_service_key" {
  description = "Content Understanding service key"
  value       = azurerm_cognitive_account.content.primary_access_key
  sensitive   = true
}

output "content_storage_account" {
  description = "Content storage account name"
  value       = azurerm_storage_account.content.name
}

output "content_storage_key" {
  description = "Content storage account key"
  value       = azurerm_storage_account.content.primary_access_key
  sensitive   = true
}