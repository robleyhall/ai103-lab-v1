# AI-103 Lab — Exercise 06.1: Process Document with OCR

## Objective
Extract text from a document image using OCR (Optical Character Recognition).

## Difficulty
🟢 Beginner

## Method
Python

## Steps

1. **Install required SDK:**
   ```bash
   pip install azure-ai-formrecognizer
   ```

2. **Create a test document image:**
   - Take a screenshot of any text document
   - Or use an existing image with text
   - Save as `test-document.png`

3. **Get Content Understanding credentials:**
   ```bash
   CONTENT_ENDPOINT=$(az cognitiveservices account show \
     --name $(az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='ContentUnderstanding'].name | [0]" -o tsv) \
     --resource-group certlab-rg \
     --query "properties.endpoint" -o tsv)
   
   CONTENT_KEY=$(az cognitiveservices account keys list \
     --name $(az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='ContentUnderstanding'].name | [0]" -o tsv) \
     --resource-group certlab-rg \
     --query "key1" -o tsv)
   
   echo "Endpoint: $CONTENT_ENDPOINT"
   echo "Key: ${CONTENT_KEY:0:10}..."
   ```

4. **Create Python script:**
   ```python
   # extract_text_ocr.py
   import os
   from azure.ai.formrecognizer import DocumentAnalysisClient
   from azure.core.credentials import AzureKeyCredential
   
   # Configure client
   credential = AzureKeyCredential(os.environ["CONTENT_KEY"])
   client = DocumentAnalysisClient(
       endpoint=os.environ["CONTENT_ENDPOINT"],
       credential=credential
   )
   
   # Read document image
   with open("test-document.png", "rb") as f:
       poller = client.begin_analyze_document("prebuilt-read", document=f)
   
   result = poller.result()
   
   # Extract text
   print("Extracted text:")
   print("=" * 50)
   for page in result.pages:
       for line in page.lines:
           print(line.content)
   print("=" * 50)
   
   # Show confidence scores
   print("\nConfidence scores:")
   for page in result.pages:
       for line in page.lines:
           print(f"  {line.content[:30]}... - {line.confidence:.2f}")
   ```

5. **Set environment variables:**
   ```bash
   export CONTENT_ENDPOINT="$CONTENT_ENDPOINT"
   export CONTENT_KEY="$CONTENT_KEY"
   ```

6. **Run the script:**
   ```bash
   python extract_text_ocr.py
   ```

7. **Verify the output:**
   - Script should extract text from the image
   - Text should match what's visible in the image
   - Confidence scores should be reasonable (> 0.7)

## Success Criteria
- Script executes without errors
- Text is extracted from the image
- Extracted text matches the original document
- Confidence scores are acceptable

## Troubleshooting

**If script fails with authentication error:**
- Verify Content Understanding endpoint and key are correct
- Check environment variables are set
- Verify API key has correct permissions

**If no text is extracted:**
- Check image contains readable text
- Verify image format is supported (PNG, JPEG, PDF, TIFF)
- Check image quality (not too blurry or low resolution)

**If text is incorrect:**
- Improve image quality
- Try different image formats
- Check for text orientation issues

## Exam Relevance
This exercise demonstrates:
- OCR (Optical Character Recognition) for text extraction
- Processing documents with Azure AI services
- Extracting structured data from unstructured content
- Understanding document processing pipelines

## Key Concepts
- **OCR:** Converting images of text to machine-readable text
- **Document Analysis:** Extracting information from documents
- **Confidence Scores:** Model's certainty about extracted text
- **Prebuilt Models:** Ready-to-use AI models for common tasks

## Next Steps
Once you've extracted text with OCR, proceed to Exercise 06.2 to extract structured fields from documents.