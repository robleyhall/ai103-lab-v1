# AI-103 Lab — Exercise 05.1: Extract Entities from Text

## Objective
Identify entities (people, places, organizations) in sample text using Azure AI Language.

## Difficulty
🟢 Beginner

## Method
Python

## Steps

1. **Install required SDK:**
   ```bash
   pip install azure-ai-textanalytics
   ```

2. **Get Language service credentials:**
   ```bash
   LANGUAGE_ENDPOINT=$(az cognitiveservices account show \
     --name $(az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='TextAnalytics'].name | [0]" -o tsv) \
     --resource-group certlab-rg \
     --query "properties.endpoint" -o tsv)
   
   LANGUAGE_KEY=$(az cognitiveservices account keys list \
     --name $(az cognitiveservices account list --resource-group certlab-rg --query "[?kind=='TextAnalytics'].name | [0]" -o tsv) \
     --resource-group certlab-rg \
     --query "key1" -o tsv)
   
   echo "Endpoint: $LANGUAGE_ENDPOINT"
   echo "Key: ${LANGUAGE_KEY:0:10}..."
   ```

3. **Create Python script:**
   ```python
   # extract_entities.py
   import os
   from azure.ai.textanalytics import TextAnalyticsClient
   from azure.core.credentials import AzureKeyCredential
   
   # Configure client
   credential = AzureKeyCredential(os.environ["LANGUAGE_KEY"])
   client = TextAnalyticsClient(
       endpoint=os.environ["LANGUAGE_ENDPOINT"],
       credential=credential
   )
   
   # Sample text
   text = """
   Microsoft was founded by Bill Gates and Paul Allen in 1975 in Albuquerque, New Mexico.
   The company is headquartered in Redmond, Washington, and develops software, cloud services,
   and AI solutions including Azure AI Foundry and GitHub Copilot.
   """
   
   # Extract entities
   result = client.recognize_entities(text)
   
   # Process results
   for doc in result:
       if not doc.is_error:
           print(f"Entities found in document:")
           for entity in doc.entities:
               print(f"  - {entity.text} ({entity.category}) - Confidence: {entity.confidence_score:.2f}")
       else:
           print(f"Error: {doc.error}")
   ```

4. **Set environment variables:**
   ```bash
   export LANGUAGE_ENDPOINT="$LANGUAGE_ENDPOINT"
   export LANGUAGE_KEY="$LANGUAGE_KEY"
   ```

5. **Run the script:**
   ```bash
   python extract_entities.py
   ```

6. **Verify the output:**
   - Should identify entities like:
     - Microsoft (Organization)
     - Bill Gates (Person)
     - Paul Allen (Person)
     - Albuquerque (Place)
     - New Mexico (Place)
     - Redmond (Place)
     - Washington (Place)
     - Azure AI Foundry (Product)
     - GitHub Copilot (Product)

## Success Criteria
- Script executes without errors
- Entities are correctly identified
- Entity categories are accurate
- Confidence scores are reasonable (> 0.5)

## Troubleshooting

**If script fails with authentication error:**
- Verify Language service endpoint and key are correct
- Check environment variables are set
- Verify API key has correct permissions

**If no entities are found:**
- Check text contains recognizable entities
- Verify text is not empty
- Check API quota and limits

**If entities are incorrect:**
- Review text for clarity
- Try different text samples
- Check entity category mappings

## Exam Relevance
This exercise demonstrates:
- Entity extraction from text
- Using Azure AI Language service
- Understanding named entity recognition (NER)
- Working with structured data extraction

## Key Concepts
- **Entity Extraction:** Identifying named entities in text
- **Named Entity Recognition (NER):** Classifying entities into categories
- **Confidence Score:** Model's certainty about entity identification
- **Azure AI Language:** Cognitive service for text analysis

## Next Steps
Once you've extracted entities, proceed to Exercise 05.2 to translate text between languages.