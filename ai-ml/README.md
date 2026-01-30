# 🤖 AI/ML Components

Machine learning models and AI integrations for the AWS Microservices Project platform.

## Components

### 1. Document Classification
Automatically classify uploaded documents into types (passport, I-94, tax returns, etc.)

- **Technology**: Amazon SageMaker / Comprehend Custom Classifier
- **Input**: Document image or text
- **Output**: Document type with confidence score

### 2. Named Entity Recognition (NER)
Extract key entities from immigration documents.

- **Technology**: Amazon Comprehend Custom NER
- **Entities**: Person names, dates, passport numbers, addresses, etc.

### 3. GenAI Assistant
Intelligent chatbot for immigration guidance.

- **Technology**: Amazon Bedrock (Claude 3)
- **Capabilities**: Answer questions, guide applicants, summarize cases

## Directory Structure

```
ai-ml/
├── document-classification/    # Classification model
│   ├── training/              # Training scripts
│   ├── inference/             # Inference code
│   └── data/                  # Sample training data
│
├── named-entity-recognition/  # NER model
│   ├── training/
│   ├── inference/
│   └── data/
│
└── genai-assistant/           # GenAI chatbot
    ├── prompts/               # System prompts
    ├── rag/                   # RAG implementation
    └── guardrails/            # Safety guardrails
```
