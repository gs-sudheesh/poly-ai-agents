# Poly AI Agents

A microservices architecture for AI-powered applications, featuring multiple specialized AI agents with different purposes and technology stacks.

## 🏗️ Architecture Overview

This project follows a **microservices architecture** where each AI agent service is independent and serves a specific purpose. The frontend acts as a client that intelligently chooses which service to use based on task requirements.

```
poly-ai-agents/
├── polyagent-java/           # Java Spring Boot AI Agent Service
├── polyagent-node/           # Node.js AI Agent Service (planned)
└── polyagent-frontend/       # React Frontend (planned)
```

## 🎯 Service Purposes & Technology Stack

### Java Service (`polyagent-java`) - ✅ **Active**
- **Purpose**: Enterprise-grade AI agent with complex business logic
- **Technology**: Spring Boot 3.5.6, Java 21, LangChain4j
- **AI Provider**: Google Vertex AI Gemini 2.0 Flash
- **Use Cases**: 
  - Complex business logic processing
  - Enterprise system integrations
  - Heavy computational tasks
  - Structured data analysis

### Node.js Service (`polyagent-node`) - 🔄 **Planned**
- **Purpose**: Lightweight, fast AI agent for real-time interactions
- **Technology**: Node.js, Express/Fastify, TypeScript
- **AI Provider**: TBD (OpenAI, Anthropic, or local models)
- **Use Cases**:
  - Real-time chat interactions
  - Quick responses and simple queries
  - API integrations
  - Lightweight processing

### React Frontend (`polyagent-frontend`) - 🔄 **Planned**
- **Purpose**: Unified interface for all AI services
- **Technology**: React, TypeScript, Vite
- **Features**:
  - Intelligent service selection
  - Chat interface for AI interactions
  - Response handling and display
  - Service health monitoring

## 🔄 Service Selection Strategy

The frontend will intelligently route requests based on:

| Criteria | Java Service | Node.js Service |
|----------|-------------|-----------------|
| **Response Time** | Batch processing | Real-time |
| **Complexity** | High complexity | Simple queries |
| **Integration** | Enterprise systems | Web APIs |
| **Processing** | Heavy computation | Lightweight |
| **Data Type** | Structured data | Unstructured text |

## 🚀 Getting Started

### Prerequisites
- **Java 21+** (for Java service)
- **Node.js 18+** (for Node.js service)
- **Docker & Docker Compose** (for containerized deployment)
- **Google Cloud Project** (for Java service AI provider)

### Quick Start
Each service has its own detailed documentation:

1. **Java Service**: See [polyagent-java/README.md](./polyagent-java/README.md)
2. **Node.js Service**: Coming soon
3. **React Frontend**: Coming soon

## 🏗️ Development Roadmap

### Phase 1: Foundation ✅
- [x] Java Spring Boot service with Google Gemini
- [x] Docker containerization
- [x] RESTful API endpoints
- [x] Google Cloud authentication

### Phase 2: Node.js Service 🔄
- [ ] Node.js service setup
- [ ] AI provider integration (OpenAI/Anthropic)
- [ ] Express/Fastify API framework
- [ ] Docker containerization

### Phase 3: React Frontend 🔄
- [ ] React application setup
- [ ] Service selection logic
- [ ] Chat interface components
- [ ] API client abstraction

### Phase 4: Integration & Deployment 🔄
- [ ] Service discovery mechanism
- [ ] Load balancing configuration
- [ ] Monitoring and logging
- [ ] CI/CD pipeline setup

## 🔧 Local Development

### Running Individual Services
```bash
# Java Service
cd polyagent-java
./gradlew bootRun

# Node.js Service (when ready)
cd polyagent-node
npm start

# React Frontend (when ready)
cd polyagent-frontend
npm run dev
```

### Running All Services
```bash
# From root directory
docker-compose up --build
```

## 📊 Service Communication

Services communicate via REST APIs with the following pattern:

```javascript
// Frontend service selection logic
const selectService = (request) => {
  if (request.complexity === 'high' || request.integration === 'enterprise') {
    return 'java-service';
  }
  return 'node-service';
};
```

## 🛡️ Security & Authentication

- **Java Service**: Google Cloud service account authentication
- **Node.js Service**: API key-based authentication
- **Frontend**: JWT tokens for service communication
- **Inter-service**: Mutual TLS (planned)

## 📈 Monitoring & Observability

- **Health Checks**: Each service exposes `/health` endpoint
- **Metrics**: Prometheus metrics collection
- **Logging**: Centralized logging with correlation IDs
- **Tracing**: Distributed tracing across services

## 🤝 Contributing

Each service is an independent Git repository with its own:
- Development workflow
- Testing strategy
- Deployment pipeline
- Documentation

See individual service directories for contribution guidelines.

## 📄 License

Each service may have its own license. See individual service directories for details.

## 🙏 Acknowledgments

- **LangChain4j** for Java AI framework
- **Google Vertex AI** for Gemini models
- **Spring Boot** for enterprise application framework
- **Docker** for containerization

---

**Note**: This project is in active development. The Java service is production-ready, while Node.js and React services are planned for future releases.
