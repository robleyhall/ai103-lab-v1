# AI-103 Lab — Text Analysis Module

resource "azurerm_cognitive_account" "language" {
  name                = "certlab-language-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "TextAnalytics"
  sku_name            = "S0"

  tags = {
    Lab        = "AI103"
    Module     = "05-text-analysis"
    Purpose    = "Entity extraction, sentiment analysis, key phrase detection"
    CostCenter = "CertStudy"
  }
}

resource "azurerm_cognitive_account" "translator" {
  name                = "certlab-translator-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "Translator"
  sku_name            = "S1"

  tags = {
    Lab        = "AI103"
    Module     = "05-text-analysis"
    Purpose    = "Text translation services"
    CostCenter = "CertStudy"
  }
}

resource "azurerm_cognitive_account" "speech" {
  name                = "certlab-speech-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "SpeechServices"
  sku_name            = "S0"

  tags = {
    Lab        = "AI103"
    Module     = "05-text-analysis"
    Purpose    = "Speech-to-text and text-to-speech"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

output "language_service_name" {
  description = "Text Analytics service name"
  value       = azurerm_cognitive_account.language.name
}

output "language_service_endpoint" {
  description = "Text Analytics service endpoint"
  value       = azurerm_cognitive_account.language.endpoint
}

output "language_service_key" {
  description = "Text Analytics service key"
  value       = azurerm_cognitive_account.language.primary_access_key
  sensitive   = true
}

output "translator_service_name" {
  description = "Translator service name"
  value       = azurerm_cognitive_account.translator.name
}

output "translator_service_endpoint" {
  description = "Translator service endpoint"
  value       = azurerm_cognitive_account.translator.endpoint
}

output "translator_service_key" {
  description = "Translator service key"
  value       = azurerm_cognitive_account.translator.primary_access_key
  sensitive   = true
}

output "speech_service_name" {
  description = "Speech Services name"
  value       = azurerm_cognitive_account.speech.name
}

output "speech_service_endpoint" {
  description = "Speech Services endpoint"
  value       = azurerm_cognitive_account.speech.endpoint
}

output "speech_service_key" {
  description = "Speech Services key"
  value       = azurerm_cognitive_account.speech.primary_access_key
  sensitive   = true
}