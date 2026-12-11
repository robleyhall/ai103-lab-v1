# AI-103 Lab — Agent Development Module

resource "azurerm_cognitive_account" "agent" {
  name                = "certlab-agent-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "AIServices"
  sku_name            = "S0"

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Lab        = "AI103"
    Module     = "03-agent-development"
    Purpose    = "AI agent orchestration and tool integration"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Agent configuration stored in Key Vault
resource "azurerm_key_vault_secret" "agent_config" {
  name         = "agent-config"
  value        = jsonencode({
    agent_name = "certlab-research-agent"
    system_prompt = "You are a helpful research assistant that can search documents and provide accurate information."
    tools = ["document_search", "web_search"]
    memory_enabled = true
  })
  key_vault_id = var.key_vault_id

  tags = {
    Lab        = "AI103"
    Module     = "03-agent-development"
    Purpose    = "Agent configuration"
    CostCenter = "CertStudy"
  }
}

variable "key_vault_id" {
  description = "Key Vault ID for storing agent configuration"
  type        = string
}

output "agent_service_name" {
  description = "Agent service name"
  value       = azurerm_cognitive_account.agent.name
}

output "agent_service_endpoint" {
  description = "Agent service endpoint"
  value       = azurerm_cognitive_account.agent.endpoint
}

output "agent_service_key" {
  description = "Agent service key"
  value       = azurerm_cognitive_account.agent.primary_access_key
  sensitive   = true
}