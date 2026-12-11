# AI-103 Lab — Exercise 03.1: Create Simple Agent

## Objective
Deploy a basic agent with a system prompt in Foundry.

## Difficulty
🟢 Beginner

## Method
Azure Portal

## Steps

1. **Navigate to Foundry project:**
   - Go to https://ai.azure.com
   - Open your Foundry project (`certlab-project-*`)

2. **Access Agents section:**
   - In the left navigation, click "Agents"
   - Click "Create new agent" or "New agent"

3. **Configure agent basics:**
   - **Agent name:** `certlab-research-agent`
   - **Description:** "A helpful research assistant for Azure AI questions"
   - **Model:** Select `gpt-4` from the dropdown

4. **Set system prompt:**
   ```
   You are a helpful research assistant that can search documents and provide accurate information about Azure AI services. Always cite your sources and provide clear, concise answers.
   ```

5. **Configure agent capabilities:**
   - Enable "Conversation memory" (if available)
   - Set temperature to 0.7 (balanced creativity)
   - Set max tokens to 1000

6. **Save and deploy the agent:**
   - Click "Save" or "Deploy"
   - Wait for deployment to complete

7. **Test the agent:**
   - Click "Test" or "Chat" with the agent
   - Send a test query:
     ```
     What is Azure AI Foundry and what are its main capabilities?
     ```

8. **Verify the response:**
   - Agent should respond with accurate information
   - Response should be relevant to the query
   - Response should be well-structured

## Success Criteria
- Agent created successfully
- System prompt configured correctly
- Agent responds to test queries
- Response is accurate and relevant

## Troubleshooting

**If agent creation fails:**
- Verify Foundry project is deployed: `az cognitiveservices account list --resource-group certlab-rg`
- Check your permissions (need Contributor role)
- Verify GPT-4 model is available

**If agent doesn't respond:**
- Check agent deployment status
- Verify system prompt is not empty
- Check model configuration

**If response is inaccurate:**
- Review system prompt for clarity
- Adjust temperature if needed
- Verify model selection

## Exam Relevance
This exercise demonstrates:
- Creating and configuring AI agents
- Setting system prompts for agent behavior
- Testing agent responses
- Understanding agent deployment

## Key Concepts
- **Agent:** AI assistant with tools and memory
- **System Prompt:** Instructions defining agent behavior
- **Conversation Memory:** Maintaining context across interactions
- **Agent Testing:** Validating agent responses

## Next Steps
Once you've created a simple agent, proceed to Exercise 03.2 to add tool integration.