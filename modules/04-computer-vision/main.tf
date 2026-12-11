# AI-103 Lab — Computer Vision Module

resource "azurerm_cognitive_account" "vision" {
  name                = "certlab-vision-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  kind                = "ComputerVision"
  sku_name            = "S0"

  tags = {
    Lab        = "AI103"
    Module     = "04-computer-vision"
    Purpose    = "Image analysis and generation"
    CostCenter = "CertStudy"
  }
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Image generation deployment (DALL-E)
resource "azurerm_cognitive_deployment" "dalle" {
  name                 = "dall-e-3"
  cognitive_account_id = azurerm_cognitive_account.foundry.id

  model {
    format  = "OpenAI"
    name    = "dall-e-3"
    version = "1"
  }

  sku {
    name     = "Standard"
    capacity = 1
  }
}

# Video Indexer account
resource "azurerm_media_account" "videoidx" {
  name                = "certlab-video-${random_string.suffix.result}"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name

  tags = {
    Lab        = "AI103"
    Module     = "04-computer-vision"
    Purpose    = "Video analysis and indexing"
    CostCenter = "CertStudy"
  }
}

output "vision_service_name" {
  description = "Computer Vision service name"
  value       = azurerm_cognitive_account.vision.name
}

output "vision_service_endpoint" {
  description = "Computer Vision service endpoint"
  value       = azurerm_cognitive_account.vision.endpoint
}

output "vision_service_key" {
  description = "Computer Vision service key"
  value       = azurerm_cognitive_account.vision.primary_access_key
  sensitive   = true
}

output "video_indexer_name" {
  description = "Video Indexer account name"
  value       = azurerm_media_account.videoidx.name
}