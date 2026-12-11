# AI-103 Lab — Exercise 02.1: Upload Documents to Blob Storage

## Objective
Upload sample documents for indexing in the RAG pipeline.

## Difficulty
🟢 Beginner

## Method
Azure CLI

## Steps

1. **Create a test document:**
   ```bash
   cat > test-document.txt << 'EOF'
   Azure AI Foundry is a comprehensive platform for building, deploying, and managing AI applications.
   It provides access to large language models, embeddings, and various AI services.
   Foundry enables developers to create intelligent applications using state-of-the-art AI models.
   Key features include model deployment, agent orchestration, and integrated tooling.
   EOF
   ```

2. **Get storage account name:**
   ```bash
   STORAGE_ACCOUNT=$(az storage account list --resource-group certlab-rg --query "[0].name" -o tsv)
   echo "Storage account: $STORAGE_ACCOUNT"
   ```

3. **Upload the document:**
   ```bash
   az storage blob upload \
     --account-name $STORAGE_ACCOUNT \
     --container-name documents \
     --name test-document.txt \
     --file test-document.txt \
     --auth-mode login
   ```

4. **Verify the upload:**
   ```bash
   az storage blob list \
     --account-name $STORAGE_ACCOUNT \
     --container-name documents \
     --auth-mode login \
     --output table
   ```

5. **Download and verify content:**
   ```bash
   az storage blob download \
     --account-name $STORAGE_ACCOUNT \
     --container-name documents \
     --name test-document.txt \
     --file downloaded-document.txt \
     --auth-mode login
   
   diff test-document.txt downloaded-document.txt
   ```

## Success Criteria
- Document uploaded successfully to blob storage
- Document visible in blob list
- Downloaded content matches original content
- No errors in any commands

## Troubleshooting

**If upload fails:**
- Verify storage account exists: `az storage account list --resource-group certlab-rg`
- Check container exists: `az storage container list --account-name $STORAGE_ACCOUNT`
- Verify you have permissions (need Storage Blob Data Contributor role)

**If document doesn't appear:**
- Check container name is correct (`documents`)
- Verify upload command completed successfully
- Check for errors in the upload output

## Exam Relevance
This exercise demonstrates:
- Blob storage operations for document management
- Preparation of data for RAG indexing
- Azure CLI usage for storage operations

## Key Concepts
- **Blob Storage:** Object storage for unstructured data
- **Containers:** Logical grouping of blobs
- **Document Preparation:** Preparing data for AI processing

## Next Steps
Once documents are uploaded, proceed to Exercise 02.2 to create a search index for retrieval.