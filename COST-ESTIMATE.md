# AI-103 Lab Cost Estimate

## Cost Overview

This lab uses Azure AI services with consumption-based pricing. Costs vary based on usage patterns and model selections.

**Estimated Total Lab Cost:** $15-25 (8-hour study session)  
**Monthly Cost if Left Running:** $150-200  
**Free Tier Eligibility:** Limited (most AI services have free tiers with limits)

## Per-Module Cost Breakdown

### Module 00: Foundation
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| Resource Group | N/A | $0 | $0 | N/A | Yes |
| Key Vault | Standard | $0.03 | $22 | No | Limited |
| Log Analytics | PerGB | $0.02/GB | $5-10 | No | 5GB free |

**Module 00 Subtotal:** ~$0.05/hour, ~$30/month

### Module 01: Microsoft Foundry
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| Foundry Resource | Standard | $0 | $0 | N/A | Yes |
| GPT-4 Deployment | Standard | $0.03/1K tokens | $50-100 | No | Limited |
| Embeddings | text-embedding-3-small | $0.0001/1K tokens | $5-10 | No | Yes |

**Module 01 Subtotal:** ~$0.03-0.10/hour (usage-dependent), ~$60-120/month

### Module 02: RAG Pipeline
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| AI Search | Basic | $0.10 | $73 | No | Yes (3 indexes) |
| Blob Storage | LRS | $0.02/GB | $1-5 | No | 5GB free |

**Module 02 Subtotal:** ~$0.12/hour, ~$75-80/month

### Module 03: Agent Development
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| Agent Service | Standard | $0 | $0 | N/A | Yes |
| Conversation Memory | Standard | $0.01/1K requests | $5-10 | No | Limited |

**Module 03 Subtotal:** ~$0.01-0.05/hour, ~$5-10/month

### Module 04: Computer Vision
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| AI Vision | S0 | $0.01/request | $10-20 | No | 5K requests/month |
| Image Generation | DALL-E 3 | $0.04/image | $20-40 | No | Limited |
| Video Indexer | S1 | $0.10/minute | $30-50 | No | Limited |

**Module 04 Subtotal:** ~$0.05-0.15/hour, ~$60-110/month

### Module 05: Text Analysis
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| AI Language | S0 | $0.001/request | $5-10 | No | 5K requests/month |
| Translator | S1 | $0.01/1K characters | $5-10 | No | 2M characters/month |
| Speech Services | S0 | $0.01/minute | $10-15 | No | 5 hours/month |

**Module 05 Subtotal:** ~$0.02-0.05/hour, ~$20-35/month

### Module 06: Content Understanding
| Resource | SKU | Hourly Cost | Monthly Cost | Pausable? | Free Tier? |
|----------|-----|-------------|--------------|-----------|------------|
| Content Understanding | S0 | $0.01/page | $10-20 | No | 1K pages/month |
| OCR | Read | $0.001/page | $5-10 | No | Limited |

**Module 06 Subtotal:** ~$0.01-0.03/hour, ~$15-30/month

## Total Cost Summary

### If All Modules Deployed Simultaneously
- **Hourly Cost:** ~$0.30-0.50/hour
- **Monthly Cost:** ~$200-350/month
- **8-Hour Lab Session:** ~$2.40-4.00 (actual usage)

### Recommended Study Schedule
To minimize costs:
1. Deploy modules sequentially (not all at once)
2. Complete each module in one 1-2 hour session
3. Destroy modules after completion (except Foundation)
4. Keep only Foundation and Foundry running between sessions

**Optimized 8-Hour Session Cost:** $15-25

## Cost Control Features

### Pause/Resume Scripts
- `scripts/pause-resources.sh` — Deallocate non-essential resources
- `scripts/resume-resources.sh` — Restart paused resources

### Budget Alerts
Set up Azure Cost Management alerts:
```bash
az monitor metrics alert create \
  --name "AI103-Lab-Budget-Alert" \
  --resource-group "certlab-rg" \
  --scopes "/subscriptions/<subscription-id>" \
  --condition "avg Cost > 50" \
  --evaluation-frequency 1h \
  --window-size 1h
```

### Resource Locks
Prevent accidental resource creation:
```bash
az lock create \
  --name "Prevent-Costly-Resources" \
  --resource-group "certlab-rg" \
  --lock-type CanNotDelete
```

## Free Tier Eligibility

Most Azure AI services offer free tiers:
- **Cognitive Services:** 5K-10K free transactions/month
- **AI Search:** 3 free indexes, 50MB storage
- **Blob Storage:** 5GB free storage
- **Log Analytics:** 5GB free data ingestion

**Strategy:** Use free tiers where possible, upgrade to paid SKUs only when necessary for lab exercises.

## Cost Optimization Tips

1. **Use the smallest viable SKU** — Start with F0 or S0, upgrade only if needed
2. **Batch operations** — Reduce API calls by batching requests
3. **Cache results** — Store frequently accessed data locally
4. **Monitor usage** — Check Azure Portal > Cost Management daily
5. **Clean up promptly** — Destroy resources when not in use
6. **Use consumption-based pricing** — Pay only for what you use

## Estimated Total Lab Cost

**Scenario 1: Sequential Deployment (Recommended)**
- Deploy and destroy modules one at a time
- Total cost: $15-25 for 8-hour session

**Scenario 2: All Modules Running**
- Keep all modules deployed for 8 hours
- Total cost: $2.40-4.00 for 8-hour session
- Monthly cost if left running: $200-350

**Scenario 3: Free Tier Only**
- Use only free tier resources
- Total cost: $0-5 (may have limited functionality)

## Recommended Approach

For the AI-103 lab, use **Scenario 1 (Sequential Deployment)**:
1. Deploy Foundation and Foundry (keep running)
2. Deploy one additional module at a time
3. Complete exercises and destroy module
4. Total cost: $15-25 for comprehensive lab experience

This approach balances cost with learning effectiveness while staying within reasonable budget constraints.