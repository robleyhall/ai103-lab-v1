# AI-103 Lab — Exercise 04.1: Generate Image from Text

## Objective
Use DALL-E to generate an image from a text prompt.

## Difficulty
🟢 Beginner

## Method
Python

## Steps

1. **Install required SDK:**
   ```bash
   pip install openai
   ```

2. **Get Foundry credentials:**
   ```bash
   FOUNDRY_ENDPOINT=$(az cognitiveservices account show \
     --name certlab-foundry-$(az cognitiveservices account list --resource-group certlab-rg --query "[0].name" -o tsv | sed 's/certlab-foundry-//') \
     --resource-group certlab-rg \
     --query "properties.endpoint" -o tsv)
   
   FOUNDRY_KEY=$(az cognitiveservices account keys list \
     --name $(az cognitiveservices account list --resource-group certlab-rg --query "[0].name" -o tsv) \
     --resource-group certlab-rg \
     --query "key1" -o tsv)
   
   echo "Endpoint: $FOUNDRY_ENDPOINT"
   echo "Key: ${FOUNDRY_KEY:0:10}..."
   ```

3. **Create Python script:**
   ```python
   # generate_image.py
   from openai import AzureOpenAI
   import os
   
   # Configure client
   client = AzureOpenAI(
       azure_endpoint=os.environ["FOUNDRY_ENDPOINT"],
       api_key=os.environ["FOUNDRY_KEY"],
       api_version="2024-02-01"
   )
   
   # Generate image
   prompt = "A futuristic cityscape with flying cars and neon lights, cyberpunk style"
   
   response = client.images.generate(
       model="dall-e-3",
       prompt=prompt,
       size="1024x1024",
       quality="standard",
       n=1,
   )
   
   # Get image URL
   image_url = response.data[0].url
   
   print(f"Generated image URL: {image_url}")
   print(f"Prompt: {prompt}")
   ```

4. **Set environment variables:**
   ```bash
   export FOUNDRY_ENDPOINT="$FOUNDRY_ENDPOINT"
   export FOUNDRY_KEY="$FOUNDRY_KEY"
   ```

5. **Run the script:**
   ```bash
   python generate_image.py
   ```

6. **Verify the result:**
   - Script should output an image URL
   - Open the URL in a browser to view the generated image
   - Verify the image matches the prompt description

## Success Criteria
- Script executes without errors
- Image URL is returned
- Generated image matches the prompt description
- Image quality is acceptable

## Troubleshooting

**If script fails with authentication error:**
- Verify Foundry endpoint and key are correct
- Check environment variables are set
- Verify API key has correct permissions

**If image generation fails:**
- Check DALL-E deployment exists: `az cognitiveservices account deployment list --name <foundry-name> --resource-group certlab-rg`
- Verify model name is correct (`dall-e-3`)
- Check API quota and limits

**If image doesn't match prompt:**
- Refine the prompt with more specific details
- Try different style descriptors
- Adjust image size or quality settings

## Exam Relevance
This exercise demonstrates:
- Image generation with DALL-E
- Using Azure OpenAI SDK
- Working with multimodal AI services
- Understanding image generation parameters

## Key Concepts
- **DALL-E:** OpenAI's image generation model
- **Text-to-Image:** Generating images from text descriptions
- **Image Parameters:** Size, quality, number of images
- **Azure OpenAI SDK:** Python client for Azure OpenAI services

## Next Steps
Once you've generated an image, proceed to Exercise 04.2 to analyze image content.