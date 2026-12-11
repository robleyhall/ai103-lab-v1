# AI-103: Develop AI Apps and Agents on Azure — Hands-On Lab Study Guide

Based on John Savill's AI-103 Study Cram Session

## About This Lab

This comprehensive lab guide walks you through building real Azure AI solutions for the AI-103 certification exam. You'll deploy Microsoft Foundry, build generative AI applications, create agents, implement computer vision and text analysis solutions, and practice the skills measured on the exam.

**Target Certification:** AI-103: Developing AI Apps and Agents on Azure  
**Based on:** John Savill's AI-103 Study Cram (YouTube)  
**Infrastructure as Code:** Terraform  
**Azure Region:** East US  
**Cost Level:** Moderate (production-like SKUs with optimization)  
**Subscription Type:** Visual Studio / MSDN

## How to Use This Guide

1. **Follow sequentially** — Complete modules in order (00 → 06)
2. **Deploy each module** — Use Terraform to deploy infrastructure
3. **Complete exercises** — Hands-on practice for each concept
4. **Verify understanding** — Check your knowledge before moving on
5. **Review exam relevance** — Understand how each module maps to exam objectives

## Prerequisites

### Required Knowledge
- Basic Azure concepts (resource groups, subscriptions, RBAC)
- Python programming fundamentals
- REST API concepts
- JSON data formats

### Required Tools
- Azure CLI (v2.30+)
- Terraform (v1.0+)
- Python 3.8+
- Git
- Text editor or IDE

### Required Access
- Azure subscription (Visual Studio / MSDN)
- Contributor role on subscription
- Ability to create resource groups and deploy resources

## Exam Objectives Coverage Map

| Module | Exam Domain | Weight | Coverage |
|--------|-------------|--------|----------|
| 00 - Foundation | Plan and manage Azure AI solutions | 25-30% | Infrastructure setup |
| 01 - Foundry | Plan and manage Azure AI solutions | 25-30% | Foundry configuration |
| 02 - RAG | Implement generative AI and agentic solutions | 30-35% | RAG pipelines |
| 03 - Agent | Implement generative AI and agentic solutions | 30-35% | Agent development |
| 04 - Vision | Implement computer vision solutions | 10-15% | Image/video AI |
| 05 - Language | Implement text analysis solutions | 10-15% | Text/speech AI |
| 06 - Content | Implement information extraction solutions | 10-15% | Document processing |

---

## Module 00: Foundation Setup

### Learning Objectives

After completing this module, you will be able to:
- Create Azure resource groups for AI lab resources
- Configure Azure Key Vault for secure secret storage
- Set up Log Analytics for monitoring and diagnostics
- Understand Azure resource tagging strategies

### Exam Relevance

**Domain:** Plan and manage an Azure AI solution (25-30%)  
**Skills Measured:**
- Design Azure infrastructure for AI apps and agent-based solutions
- Configure security, including managed identity, private networking, keyless credentials, and role policies

### Concepts Overview

Azure AI solutions require proper infrastructure foundation:
- **Resource Groups:** Logical containers for related resources
- **Key Vault:** Secure storage for API keys, secrets, and certificates
- **Log Analytics:** Centralized logging and monitoring
- **Resource Tagging:** Organize and track costs

### Deploy

```bash
cd modules/00-foundation
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- Resource group: `certlab-rg`
- Key Vault: `certlab-kv-<random>`
- Log Analytics: `certlab-la-<random>`

**Deployment Time:** 5-10 minutes  
**Cost Impact:** ~$0.05/hour, ~$30/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List resource group
az group show --name certlab-rg

# List Key Vault
az keyvault list --resource-group certlab-rg

# List Log Analytics
az monitor log-analytics workspace list --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to https://portal.azure.com
2. Search for "Resource groups"
3. Find `certlab-rg`
4. Click to view deployed resources
5. Explore Key Vault and Log Analytics

### Exercises

#### Exercise 00.1: Verify Resource Creation 🟢

**Objective:** Confirm all foundation resources are deployed

**Method:** Azure CLI

**Steps:**
1. Run `az resource list --resource-group certlab-rg --output table`
2. Verify you see Key Vault and Log Analytics
3. Check resource tags include `Lab=AI103`

**Success Criteria:** All three resources visible with correct tags

#### Exercise 00.2: Store a Secret in Key Vault 🟡

**Objective:** Store a test secret in Key Vault

**Method:** Azure CLI

**Steps:**
1. Get Key Vault name: `az keyvault list --resource-group certlab-rg --query "[0].name" -o tsv`
2. Store secret: `az keyvault secret set --vault-name <vault-name> --name "test-secret" --value "test-value"`
3. Retrieve secret: `az keyvault secret show --vault-name <vault-name> --name "test-secret"`

**Success Criteria:** Secret stored and retrievable

#### Exercise 00.3: Query Log Analytics 🟡

**Objective:** Verify Log Analytics is receiving data

**Method:** Azure Portal

**Steps:**
1. Navigate to Log Analytics workspace
2. Click "Logs" in left menu
3. Run query: `AzureActivity | take 10`
4. Verify activity logs appear

**Success Criteria:** Activity logs visible in query results

### Key Takeaways

- Resource groups provide logical organization and simplifies cleanup
- Key Vault is essential for secure credential management
- Log Analytics enables monitoring and troubleshooting
- Proper tagging enables cost tracking and resource management

### Cram Session Reference

**Section:** Introduction and Microsoft learning resources (00:00-01:17)  
**Key Quote:** "Make sure you go through the Microsoft exam site, look at the learn modules, try all the various things out."

---

## Module 01: Microsoft Foundry

### Learning Objectives

After completing this module, you will be able to:
- Create and configure Microsoft Foundry resources
- Set up Foundry projects for model deployment
- Deploy and configure AI models (GPT-4, embeddings)
- Understand Foundry endpoints and API integration

### Exam Relevance

**Domain:** Plan and manage an Azure AI solution (25-30%)  
**Skills Measured:**
- Choose the appropriate Foundry services for generative AI and agents
- Set up AI solutions in Foundry
- Choose appropriate deployment options
- Configure model and agent deployments

### Concepts Overview

Microsoft Foundry is the central platform for AI development:
- **Foundry Resource:** Top-level Azure resource for AI services
- **Foundry Project:** Isolated workspace for models and agents
- **Model Deployments:** Deploy LLMs, embeddings, vision models
- **Endpoints:** API endpoints for model access

### Deploy

```bash
cd modules/01-foundry
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- Foundry Resource: `certlab-foundry-<random>`
- Foundry Project: `certlab-project-<random>`
- Model Deployments: GPT-4, text-embedding-3-small

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.03-0.10/hour (usage-dependent), ~$60-120/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List Foundry resources
az cognitiveservices account list --resource-group certlab-rg

# Get Foundry endpoint
az cognitiveservices account show \
  --name certlab-foundry-<random> \
  --resource-group certlab-rg \
  --query "properties.endpoint"
```

#### Azure Portal Walkthrough

1. Navigate to https://ai.azure.com
2. Sign in with your Azure account
3. Find your Foundry project
4. Explore Models, Agents, and Tools sections

### Exercises

#### Exercise 01.1: Access Foundry Playground 🟢

**Objective:** Test model deployment via playground

**Method:** Azure Portal

**Steps:**
1. Navigate to https://ai.azure.com
2. Open your Foundry project
3. Go to "Playground"
4. Select GPT-4 model
5. Send test prompt: "Explain what Azure AI Foundry is"

**Success Criteria:** Model responds with accurate information

#### Exercise 01.2: Retrieve API Credentials 🟡

**Objective:** Get API endpoint and key for programmatic access

**Method:** Azure CLI

**Steps:**
1. Get endpoint: `az cognitiveservices account show --name <foundry-name> --resource-group certlab-rg --query "properties.endpoint" -o tsv`
2. Get key: `az cognitiveservices account keys list --name <foundry-name> --resource-group certlab-rg --query "key1" -o tsv`
3. Store in environment variables

**Success Criteria:** Endpoint and key retrieved successfully

#### Exercise 01.3: Test API Call 🔴

**Objective:** Make a direct API call to the deployed model

**Method:** Python

**Steps:**
1. Install SDK: `pip install openai`
2. Write Python script to call GPT-4
3. Verify response matches playground output

**Success Criteria:** API call returns valid response

### Key Takeaways

- Foundry is the central hub for AI model deployment
- Projects provide isolation for different workloads
- Multiple deployment options exist (standard, batch, managed)
- API access enables programmatic integration

### Cram Session Reference

**Section:** Foundry resource and project (06:55-14:35)  
**Key Quote:** "The core platform we're going to use here is Microsoft Foundry... we create a foundry resource and this we actually create in Azure and then within the resource we have one or more foundry projects."

---

## Module 02: RAG Pipeline

### Learning Objectives

After completing this module, you will be able to:
- Deploy Azure AI Search service
- Create search indexes for document retrieval
- Implement RAG (Retrieval-Augmented Generation) pipelines
- Configure vector search and hybrid search

### Exam Relevance

**Domain:** Implement generative AI and agentic solutions (30-35%)  
**Skills Measured:**
- Implement retrieval-augmented generation (RAG) in an application
- Choose an appropriate method for retrieval and indexing
- Build agents that integrate retrieval, function-calling, and conversation memory

### Concepts Overview

RAG combines retrieval and generation:
- **Azure AI Search:** Vector and hybrid search service
- **Search Index:** Indexed documents for retrieval
- **Embeddings:** Vector representations of text
- **RAG Pattern:** Retrieve relevant context, then generate response

### Deploy

```bash
cd modules/02-rag-pipeline
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- AI Search Service: `certlab-search-<random>`
- Search Index: `certlab-index`
- Blob Storage: `certlabstorage<random>`

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.12/hour, ~$75-80/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List AI Search services
az search service list --resource-group certlab-rg

# List indexes
az search index list --service-name <search-name> --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to AI Search service
2. Go to "Indexes" section
3. Explore index schema and documents

### Exercises

#### Exercise 02.1: Upload Documents to Blob Storage 🟢

**Objective:** Upload sample documents for indexing

**Method:** Azure CLI

**Steps:**
1. Create test document (text file)
2. Upload to blob storage: `az storage blob upload --account-name <storage> --container-name documents --name test.txt --file test.txt`
3. Verify upload: `az storage blob list --account-name <storage> --container-name documents`

**Success Criteria:** Document visible in blob storage

#### Exercise 02.2: Create Search Index 🟡

**Objective:** Create index with vector embeddings

**Method:** Python

**Steps:**
1. Install SDK: `pip install azure-search-documents`
2. Write script to create index with embedding field
3. Verify index creation

**Success Criteria:** Index created with correct schema

#### Exercise 02.3: Implement RAG Query 🔴

**Objective:** Build complete RAG pipeline

**Method:** Python

**Steps:**
1. Upload document to index
2. Generate embedding for query
3. Search index for relevant documents
4. Send context + query to GPT-4
5. Verify response includes retrieved information

**Success Criteria:** RAG pipeline returns accurate, grounded response

### Key Takeaways

- RAG improves accuracy by grounding responses in retrieved data
- Vector search enables semantic similarity matching
- Hybrid search combines vector and keyword search
- Proper chunking strategy improves retrieval quality

### Cram Session Reference

**Section:** Models and model deployment options (14:35-29:44)  
**Key Quote:** "Implement retrieval-augmented generation (RAG) in an application"

---

## Module 03: Agent Development

### Learning Objectives

After completing this module, you will be able to:
- Create and configure AI agents in Foundry
- Integrate tools and functions with agents
- Implement conversation memory and state management
- Build multi-agent orchestration workflows

### Exam Relevance

**Domain:** Implement generative AI and agentic solutions (30-35%)  
**Skills Measured:**
- Define agent roles, goals, conversation-tracking approach, and tool schemas
- Build agents that integrate retrieval, function-calling, and conversation memory
- Implement orchestrated multi-agent solutions

### Concepts Overview

AI agents combine LLMs with tools and memory:
- **Agent Service:** Orchestrates agent behavior
- **Tool Integration:** Custom functions and APIs
- **Conversation Memory:** State management across interactions
- **Multi-Agent Workflows:** Coordinate multiple specialized agents

### Deploy

```bash
cd modules/03-agent-development
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- Agent Service: `certlab-agent-<random>`
- Tool Integrations: Custom functions
- Conversation Memory: State storage

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.01-0.05/hour, ~$5-10/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List agent resources
az resource list --resource-group certlab-rg --resource-type "Microsoft.CognitiveServices/accounts"

# Check agent configuration
az resource show --name <agent-name> --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to Foundry project
2. Go to "Agents" section
3. Explore agent configurations and tools

### Exercises

#### Exercise 03.1: Create Simple Agent 🟢

**Objective:** Deploy basic agent with system prompt

**Method:** Azure Portal

**Steps:**
1. Navigate to Foundry project > Agents
2. Create new agent
3. Configure system prompt: "You are a helpful Azure AI assistant"
4. Test agent with sample query

**Success Criteria:** Agent responds appropriately to queries

#### Exercise 03.2: Add Tool Integration 🟡

**Objective:** Integrate custom function with agent

**Method:** Python

**Steps:**
1. Define custom function (e.g., weather lookup)
2. Register function with agent
3. Test agent using the function

**Success Criteria:** Agent successfully calls custom function

#### Exercise 03.3: Build Multi-Agent Workflow 🔴

**Objective:** Create orchestrated multi-agent solution

**Method:** Python

**Steps:**
1. Create two specialized agents (researcher, writer)
2. Implement orchestration logic
3. Test workflow with complex query

**Success Criteria:** Agents collaborate to complete task

### Key Takeaways

- Agents extend LLMs with tools and memory
- Tool integration enables real-world actions
- Conversation memory maintains context
- Multi-agent workflows handle complex tasks

### Cram Session Reference

**Section:** Tools and OpenAI responses tools (53:23-57:25)  
**Key Quote:** "Build agents that integrate retrieval, function-calling, and conversation memory"

---

## Module 04: Computer Vision

### Learning Objectives

After completing this module, you will be able to:
- Implement image generation solutions
- Build multimodal understanding workflows
- Configure video analysis pipelines
- Apply responsible AI filters to visual content

### Exam Relevance

**Domain:** Implement computer vision solutions (10-15%)  
**Skills Measured:**
- Implement a solution that generates images from text prompts
- Build a solution that analyzes visual context by using multimodal models
- Implement responsible AI for multimodal content

### Concepts Overview

Computer vision solutions include:
- **Image Generation:** DALL-E integration
- **Multimodal Understanding:** Visual context analysis
- **Video Analysis:** Process and interpret video segments
- **Content Safety:** Filter unsafe visual content

### Deploy

```bash
cd modules/04-computer-vision
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- AI Vision Service: `certlab-vision-<random>`
- Image Generation: DALL-E deployment
- Video Indexer: Video analysis service

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.05-0.15/hour, ~$60-110/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List vision resources
az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='ComputerVision']"

# Test image analysis
az cognitiveservices account show --name <vision-name> --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to AI Vision service
2. Explore image analysis capabilities
3. Test video indexing features

### Exercises

#### Exercise 04.1: Generate Image from Text 🟢

**Objective:** Use DALL-E to generate image

**Method:** Python

**Steps:**
1. Install SDK: `pip install openai`
2. Write script to generate image
3. Verify image generation

**Success Criteria:** Image generated successfully

#### Exercise 04.2: Analyze Image Content 🟡

**Objective:** Extract visual information from image

**Method:** Azure CLI

**Steps:**
1. Upload test image
2. Run image analysis
3. Extract tags, descriptions, objects

**Success Criteria:** Analysis returns accurate metadata

#### Exercise 04.3: Implement Video Analysis 🔴

**Objective:** Process video segments

**Method:** Python

**Steps:**
1. Upload video to Video Indexer
2. Process video segments
3. Extract insights (transcription, objects, faces)

**Success Criteria:** Video analysis completes with insights

### Key Takeaways

- Image generation enables creative applications
- Multimodal understanding combines text and visual analysis
- Video analysis extracts insights from video content
- Content safety filters prevent inappropriate outputs

### Cram Session Reference

**Section:** Models and inference tasks (14:35-25:15)  
**Key Quote:** "There are also ones that can actually generate full videos... I can monitor like all of the models, hey, how many requests I've made, the estimated cost"

---

## Module 05: Text Analysis

### Learning Objectives

After completing this module, you will be able to:
- Implement entity extraction and sentiment analysis
- Build translation solutions with Azure Translator
- Integrate speech-to-text and text-to-speech
- Customize language model outputs for domain tasks

### Exam Relevance

**Domain:** Implement text analysis solutions (10-15%)  
**Skills Measured:**
- Implement solutions to extract entities, topics, summaries
- Configure detection of sentiment, tone, safety issues
- Build solutions that translate text
- Implement workflows to convert speech to text and text to speech

### Concepts Overview

Text analysis solutions include:
- **Entity Extraction:** Identify people, places, organizations
- **Sentiment Analysis:** Detect emotional tone
- **Translation:** Multi-language support
- **Speech Services:** Speech-to-text and text-to-speech

### Deploy

```bash
cd modules/05-text-analysis
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- AI Language Service: `certlab-language-<random>`
- Translator Service: `certlab-translator-<random>`
- Speech Service: `certlab-speech-<random>`

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.02-0.05/hour, ~$20-35/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List language resources
az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='TextAnalytics']"

# Test text analysis
az cognitiveservices account show --name <language-name> --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to AI Language service
2. Explore text analysis capabilities
3. Test translation features

### Exercises

#### Exercise 05.1: Extract Entities from Text 🟢

**Objective:** Identify entities in sample text

**Method:** Python

**Steps:**
1. Install SDK: `pip install azure-ai-textanalytics`
2. Write script to extract entities
3. Verify entity detection

**Success Criteria:** Entities correctly identified

#### Exercise 05.2: Translate Text 🟡

**Objective:** Translate text between languages

**Method:** Azure CLI

**Steps:**
1. Get Translator endpoint and key
2. Make translation API call
3. Verify translation accuracy

**Success Criteria:** Translation completes successfully

#### Exercise 05.3: Speech-to-Text Conversion 🔴

**Objective:** Convert audio to text

**Method:** Python

**Steps:**
1. Install SDK: `pip install azure-cognitiveservices-speech`
2. Upload audio file
3. Convert speech to text
4. Verify transcription accuracy

**Success Criteria:** Transcription matches audio content

### Key Takeaways

- Entity extraction enables structured data extraction
- Sentiment analysis provides emotional context
- Translation enables multi-language applications
- Speech services enable voice interactions

### Cram Session Reference

**Section:** Foundry services (57:25-end)  
**Key Quote:** "Implement solutions to extract entities, topics, summaries, and structured JSON outputs"

---

## Module 06: Content Understanding

### Learning Objectives

After completing this module, you will be able to:
- Implement document processing pipelines
- Extract structured data from documents
- Configure OCR for text extraction
- Build field extraction workflows

### Exam Relevance

**Domain:** Implement information extraction solutions (10-15%)  
**Skills Measured:**
- Extract information by using multimodal pipelines
- Produce clean, grounded representations for agents and RAG
- Implement analyzers for generating structured outputs

### Concepts Overview

Content understanding solutions include:
- **Content Understanding:** Document processing service
- **OCR:** Extract text from images
- **Field Extraction:** Identify structured data
- **Layout Analysis:** Understand document structure

### Deploy

```bash
cd modules/06-content-understanding
terraform init
terraform plan
terraform apply
```

**Expected Output:**
- Content Understanding Service: `certlab-content-<random>`
- OCR Capabilities: Text extraction
- Field Extraction: Structured data

**Deployment Time:** 10-15 minutes  
**Cost Impact:** ~$0.01-0.03/hour, ~$15-30/month

### Explore & Verify

#### Azure CLI Verification

```bash
# List content understanding resources
az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='ContentUnderstanding']"

# Test document processing
az cognitiveservices account show --name <content-name> --resource-group certlab-rg
```

#### Azure Portal Walkthrough

1. Navigate to Content Understanding service
2. Explore document processing capabilities
3. Test field extraction features

### Exercises

#### Exercise 06.1: Process Document with OCR 🟢

**Objective:** Extract text from document image

**Method:** Python

**Steps:**
1. Install SDK: `pip install azure-ai-formrecognizer`
2. Upload document image
3. Extract text using OCR
4. Verify text extraction

**Success Criteria:** Text extracted accurately

#### Exercise 06.2: Extract Structured Fields 🟡

**Objective:** Identify key fields in document

**Method:** Python

**Steps:**
1. Define field schema (e.g., invoice number, date, amount)
2. Process document with field extraction
3. Verify field values

**Success Criteria:** Fields correctly extracted

#### Exercise 06.3: Build Document Processing Pipeline 🔴

**Objective:** Complete end-to-end document processing

**Method:** Python

**Steps:**
1. Upload document
2. Run OCR and layout analysis
3. Extract structured fields
4. Store results in search index

**Success Criteria:** Pipeline processes document successfully

### Key Takeaways

- Content understanding enables automated document processing
- OCR extracts text from images and scanned documents
- Field extraction identifies structured data
- Layout analysis understands document structure

### Cram Session Reference

**Section:** Azure content understanding (end of video)  
**Key Quote:** "Azure content understanding... this is like a pre-baked service for specific things... I can give it images, documents, forms, audio, video"

---

## Comprehensive Review

### What You've Built

Across all modules, you've deployed:
- **Foundation Infrastructure:** Resource groups, Key Vault, Log Analytics
- **Microsoft Foundry:** Central AI platform with model deployments
- **RAG Pipeline:** Search service with vector embeddings
- **Agent Development:** AI agents with tool integration
- **Computer Vision:** Image generation and video analysis
- **Text Analysis:** Entity extraction, translation, speech services
- **Content Understanding:** Document processing and field extraction

### What You've Learned

**Plan and manage Azure AI solutions (25-30%):**
- Design Azure infrastructure for AI solutions
- Configure Foundry resources and projects
- Implement security and monitoring

**Implement generative AI and agentic solutions (30-35%):**
- Build RAG pipelines
- Create and orchestrate AI agents
- Integrate tools and conversation memory

**Implement computer vision solutions (10-15%):**
- Generate images from text
- Analyze visual content
- Process video segments

**Implement text analysis solutions (10-15%):**
- Extract entities and sentiment
- Translate text
- Convert speech to text

**Implement information extraction solutions (10-15%):**
- Process documents with OCR
- Extract structured fields
- Build document processing pipelines

### Exam Readiness Checklist

- [ ] I can deploy and configure Microsoft Foundry
- [ ] I can build RAG pipelines with Azure AI Search
- [ ] I can create and orchestrate AI agents
- [ ] I can implement image generation and analysis
- [ ] I can extract entities and sentiment from text
- [ ] I can process documents with OCR and field extraction
- [ ] I can apply responsible AI principles and safety filters
- [ ] I can monitor and secure AI systems

### Practice Questions

1. **Which Azure service provides vector search for RAG pipelines?**
   - A) Azure AI Vision
   - B) Azure AI Search
   - C) Azure Content Understanding
   - D) Azure Translator

   **Answer:** B

2. **What is the primary purpose of Microsoft Foundry?**
   - A) Document processing
   - B) Central AI platform for model deployment
   - C) Video analysis
   - D) Speech synthesis

   **Answer:** B

3. **Which domain has the highest weight on the AI-103 exam?**
   - A) Plan and manage Azure AI solutions
   - B) Implement generative AI and agentic solutions
   - C) Implement computer vision solutions
   - D) Implement text analysis solutions

   **Answer:** B (30-35%)

4. **What enables agents to perform real-world actions?**
   - A) Conversation memory
   - B) Tool integration
   - C) System prompts
   - D) Model parameters

   **Answer:** B

5. **Which service extracts structured data from documents?**
   - A) Azure AI Language
   - B) Azure AI Vision
   - C) Content Understanding
   - D) Azure Translator

   **Answer:** C

### Knowledge Gaps & Additional Study

Topics not fully covered in this lab:
- Advanced prompt engineering techniques
- Model fine-tuning and customization
- Production deployment patterns
- Cost optimization strategies
- Advanced security configurations

**Recommended Resources:**
- [Microsoft Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)
- [Azure AI Services Documentation](https://learn.microsoft.com/en-us/azure/ai-services/)
- [AI-103 Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/ai-103)

### Official Microsoft Resources

- [AI-103 Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/ai-103)
- [AI-103 Exam Registration](https://learn.microsoft.com/en-us/credentials/certifications/exams/ai-103/)
- [Practice Assessment](https://learn.microsoft.com/en-us/credentials/certifications/exams/ai-103/practice/assessment?assessment-type=practice)
- [Exam Sandbox](https://aka.ms/examdemo)
- [Microsoft Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)

### Next Steps

1. **Practice Assessment:** Take the free practice assessment on Microsoft Learn
2. **Exam Registration:** Schedule your exam when ready
3. **Additional Practice:** Re-deploy specific modules for more practice
4. **Stay Current:** Follow Microsoft AI blog and documentation updates

---

**Congratulations!** You've completed the AI-103 hands-on lab. Review the exam readiness checklist, take the practice assessment, and schedule your exam when you're confident in your knowledge.

**Good luck with your AI-103 certification!**