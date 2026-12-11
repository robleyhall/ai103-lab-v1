# AI-103 Lab — Exercise 01.1: Access Foundry Playground

## Objective
Test model deployment via the Foundry playground interface.

## Difficulty
🟢 Beginner

## Method
Azure Portal

## Steps

1. **Navigate to Microsoft Foundry:**
   - Go to https://ai.azure.com
   - Sign in with your Azure account

2. **Find your Foundry project:**
   - Look for the project named `certlab-project-*`
   - Click to open the project

3. **Access the Playground:**
   - In the left navigation, click "Playground"
   - Select "Chat" from the playground options

4. **Select the GPT-4 model:**
   - From the model dropdown, select `gpt-4`
   - Verify the model version is `0613`

5. **Send a test prompt:**
   ```
   Explain what Azure AI Foundry is and its main capabilities.
   ```

6. **Verify the response:**
   - The model should respond with accurate information about Foundry
   - Check that the response is coherent and relevant

## Success Criteria
- Playground loads successfully
- GPT-4 model is available for selection
- Model responds to the test prompt with accurate information
- Response time is reasonable (< 10 seconds)

## Troubleshooting

**If the playground doesn't load:**
- Verify your Foundry resource is deployed: `az cognitiveservices account list --resource-group certlab-rg`
- Check your account permissions (need Contributor role)

**If the model isn't available:**
- Verify the GPT-4 deployment: `az cognitiveservices account deployment list --name <foundry-name> --resource-group certlab-rg`
- Check deployment status in Azure Portal

**If the model doesn't respond:**
- Check your API quota and limits
- Verify the deployment has capacity (check SKU capacity)

## Exam Relevance
This exercise demonstrates:
- Accessing deployed models via the Foundry interface
- Understanding model selection and configuration
- Testing model responses before integration

## Key Concepts
- **Playground:** Interactive interface for testing models
- **Model Selection:** Choose appropriate models for different tasks
- **Response Validation:** Verify model outputs are accurate and relevant

## Next Steps
Once you've tested the playground, proceed to Exercise 01.2 to retrieve API credentials for programmatic access.