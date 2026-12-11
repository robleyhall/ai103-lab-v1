# AI-103 Lab — Microsoft Foundry Module

resource "azurerm_cognitive_account" "foundry" {
  name                = "certlab-foundry-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "AIServices"
  sku_name            = "S0"

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Lab        = "AI103"
    Module     = "01-foundry"
    Purpose    = "Microsoft Foundry for AI model deployment"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# GPT-4 Model Deployment
resource "azurerm_cognitive_deployment" "gpt4" {
  name                 = "gpt-4"
  cognitive_account_id = azurerm_cognitive_account.foundry.id

  model {
    format  = "OpenAI"
    name    = "gpt-4"
    version = "0613"
  }

  sku {
    name     = "Standard"
    capacity = 10
  }
}

# Embeddings Model Deployment
resource "azurerm_cognitive_deployment" "embeddings" {
  name                 = "text-embedding-3-small"
  cognitive_account_id = azurerm_cognitive_account.foundry.id

  model {
    format  = "OpenAI"
    name    = "text-embedding-3-small"
    version = "1"
  }

  sku {
    name     = "Standard"
    capacity = 10
  }
}

output "foundry_endpoint" {
  description = "Foundry endpoint URL"
  value       = azurerm_cognitive_account.foundry.endpoint
}

output "foundry_name" {
  description = "Foundry resource name"
  value       = azurerm_cognitive_account.foundry.name
}

output "foundry_primary_key" {
  description = "Foundry primary key"
  value       = azurerm_cognitive_account.foundry.primary_access_key
  sensitive   = true
}

output "gpt4_deployment_name" {
  description = "GPT-4 deployment name"
  value       = azurerm_cognitive_deployment.gpt4.name
}

output "embeddings_deployment_name" {
  description = "Embeddings deployment name"
  value       = azurerm_cognitive_deployment.embeddings.name
}