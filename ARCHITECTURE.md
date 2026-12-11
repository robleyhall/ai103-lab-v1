# AI-103 Lab Architecture

## Overview

This lab deploys a series of Azure AI resources organized into modules. Each module builds on the previous one, creating a complete AI application environment.

## Architecture Diagram

```mermaid
graph TB
    subgraph "Foundation Module (00)"
        RG[Resource Group]
        KV[Key Vault]
        LA[Log Analytics]
    end
    
    subgraph "Foundry Module (01)"
        FR[Foundry Resource]
        FP[Foundry Project]
        MD[Model Deployments]
    end
    
    subgraph "RAG Module (02)"
        SR[AI Search]
        IDX[Search Index]
        DOCS[Document Storage]
    end
    
    subgraph "Agent Module (03)"
        AG[Agent Service]
        TOOLS[Tool Integrations]
        MEM[Conversation Memory]
    end
    
    subgraph "Vision Module (04)"
        CV[Computer Vision]
        IMG[Image Generation]
        VID[Video Analysis]
    end
    
    subgraph "Language Module (05)"
        TA[Text Analytics]
        TR[Translator]
        SP[Speech Services]
    end
    
    subgraph "Content Module (06)"
        CU[Content Understanding]
        OCR[OCR Processing]
        EXT[Field Extraction]
    end
    
    RG --> FR
    FR --> FP
    FP --> MD
    FP --> SR
    SR --> IDX
    FP --> AG
    AG --> TOOLS
    AG --> MEM
    FP --> CV
    FP --> TA
    FP --> CU
    
    KV -.-> FR
    LA -.-> FR
```

## Module Dependencies

1. **Module 00 (Foundation)** — No dependencies, deploys first
2. **Module 01 (Foundry)** — Depends on Module 00
3. **Module 02 (RAG)** — Depends on Module 01
4. **Module 03 (Agent)** — Depends on Module 01
5. **Module 04 (Vision)** — Depends on Module 01
6. **Module 05 (Language)** — Depends on Module 01
7. **Module 06 (Content)** — Depends on Module 01

## Resource Inventory

### Module 00: Foundation
- **Resource Group** — Container for all lab resources
- **Key Vault** — Secure storage for API keys and secrets
- **Log Analytics** — Monitoring and diagnostics

### Module 01: Microsoft Foundry
- **Foundry Resource** — Central AI service hub
- **Foundry Project** — Isolated workspace for models and agents
- **Model Deployments** — GPT-4, embeddings, vision models

### Module 02: RAG Pipeline
- **Azure AI Search** — Vector and hybrid search service
- **Search Index** — Indexed documents for retrieval
- **Blob Storage** — Source documents for indexing

### Module 03: Agent Development
- **Foundry Agent Service** — Agent orchestration
- **Tool Integrations** — Custom functions and APIs
- **Conversation Memory** — State management

### Module 04: Computer Vision
- **Azure AI Vision** — Image analysis and generation
- **Image Generation** — DALL-E integration
- **Video Indexer** — Video analysis workflows

### Module 05: Text Analysis
- **Azure AI Language** — Entity extraction, sentiment
- **Azure Translator** — Multi-language support
- **Azure AI Speech** — Speech-to-text and text-to-speech

### Module 06: Content Understanding
- **Content Understanding** — Document processing
- **OCR Capabilities** — Text extraction from images
- **Field Extraction** — Structured data extraction

## Network Topology

All resources deploy to the same region (East US) with:
- Default Azure virtual network
- No public endpoints (private by default)
- Managed identity for inter-service authentication

## Security Architecture

- **Authentication:** Managed identity and API keys
- **Secrets:** Azure Key Vault for sensitive data
- **Authorization:** Role-based access control (RBAC)
- **Monitoring:** Log Analytics for audit trails
- **Data Privacy:** No data persistence beyond lab duration

## Cost Optimization

- Use consumption-based pricing (pay-per-use)
- Deploy only required model SKUs
- Pause resources between study sessions
- Clean up after lab completion

## Exam Relevance

This architecture maps to AI-103 exam objectives:
- **Plan and manage Azure AI solutions (25-30%)** — Modules 00-01
- **Implement generative AI and agentic solutions (30-35%)** — Modules 01-03
- **Implement computer vision solutions (10-15%)** — Module 04
- **Implement text analysis solutions (10-15%)** — Module 05
- **Implement information extraction solutions (10-15%)** — Module 06