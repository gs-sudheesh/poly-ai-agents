# Polyagent - AI Agent with LangChain4j and Google Gemini

A Spring Boot application that integrates with Google's Vertex AI Gemini models using LangChain4j, providing a RESTful API for AI-powered conversations.

## 🚀 Features

- **Spring Boot 3.5.6** with Java 21
- **LangChain4j** integration with Google Vertex AI Gemini
- **Docker & Docker Compose** setup for easy deployment
- **Google Cloud authentication** with service account
- **RESTful API** endpoints for AI interactions
- **Environment-based configuration** with `.env` support
- **Billing alerts** and cost monitoring

## 📋 Prerequisites

- **Java 21** or higher
- **Docker** and **Docker Compose**
- **Google Cloud Project** with billing enabled
- **Vertex AI API** enabled
- **Service Account** with Vertex AI User role

## 🛠️ Project Structure

```
polyagent-java/
├── src/main/java/com/ai/polyagent/
│   ├── PolyagentApplication.java          # Main Spring Boot application
│   ├── agent/
│   │   └── SimpleAgent.java              # AI agent service
│   ├── controller/
│   │   └── AgentController.java          # REST API controller
│   ├── service/                          # Business logic services
│   └── config/                           # Configuration classes
├── src/main/resources/
│   └── application.yml                   # Application configuration
├── build.gradle                          # Gradle build configuration
├── Dockerfile                            # Docker image definition
├── docker-compose.yml                    # Docker Compose setup
├── .env                                  # Environment variables
├── .gitignore                            # Git ignore rules
├── setup-auth.sh                         # Authentication setup script
└── README.md
```

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone <repository-url>
cd polyagent-java
```

### 2. Environment Configuration

Create a `.env` file in the `polyagent-java` directory:

```bash
# Google Cloud Configuration
GCP_PROJECT_ID=your-project-id
GCP_LOCATION=us-central1

# Service Account Key Path
GOOGLE_APPLICATION_CREDENTIALS=gemini_json/polyagent-service-account.json
```

### 3. Google Cloud Setup

#### Enable Required APIs
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your project
3. Enable **Vertex AI API**: https://console.developers.google.com/apis/api/aiplatform.googleapis.com/overview?project=YOUR_PROJECT_ID

#### Create Service Account
1. Go to [Service Accounts](https://console.cloud.google.com/iam-admin/serviceaccounts)
2. Click **"Create Service Account"**
3. Name: `polyagent-service-account`
4. Add role: **"Vertex AI User"**
5. Create and download JSON key
6. Place it in `gemini_json/polyagent-service-account.json`

#### Setup Billing Alerts (Optional)
1. Go to [Billing Console](https://console.cloud.google.com/billing)
2. Create budget with alerts
3. Add team members with **"Project Billing Manager"** role
4. Enable **"Email alerts to billing admin and users"**

### 4. Run with Docker Compose

```bash
# Build and start the application
docker-compose up --build

# Or run in background
docker-compose up --build -d
```

### 5. Test the API

```bash
# Test GET endpoint
curl http://localhost:8080/api/agent/test

# Test AI agent
curl -X POST http://localhost:8080/api/agent/ask \
  -H "Content-Type: application/json" \
  -d '"What is LangChain4j?"'
```

## 🔧 Configuration

### Application Configuration (`application.yml`)

```yaml
spring:
  application:
    name: polyagent

langchain4j:
  vertex-ai:
    gemini:
      project-id: ${GCP_PROJECT_ID}
      location: ${GCP_LOCATION:us-central1}
      model-name: gemini-2.0-flash-exp
```

### Environment Variables (`.env`)

```bash
# Required
GCP_PROJECT_ID=your-google-cloud-project-id
GCP_LOCATION=us-central1

# Service Account Authentication
GOOGLE_APPLICATION_CREDENTIALS=gemini_json/polyagent-service-account.json
```

## 📚 API Endpoints

### GET `/api/agent/test`
- **Description**: Health check endpoint
- **Response**: `"Controller is working!"`

### POST `/api/agent/ask`
- **Description**: Send a message to the AI agent
- **Request Body**: JSON string with your question
- **Response**: AI-generated response

**Example:**
```bash
curl -X POST http://localhost:8080/api/agent/ask \
  -H "Content-Type: application/json" \
  -d '"What is artificial intelligence?"'
```

## 🐳 Docker Setup

### Dockerfile
```dockerfile
FROM openjdk:21-jdk-slim
WORKDIR /app
COPY build/libs/*.jar app.jar
EXPOSE 8080
CMD ["java", "-jar", "app.jar"]
```

### Docker Compose Services

1. **polyagent**: Main Spring Boot application
2. **gcloud-setup**: Google Cloud CLI for authentication

## 💰 Cost Management

### Current Model: Gemini 2.0 Flash Exp
- **Status**: FREE (experimental phase)
- **No charges** during experimental period

### Future Costs (when GA):
- **Input tokens**: ~$0.075 per 1M tokens
- **Output tokens**: ~$0.30 per 1M tokens
- **Typical cost**: ~$0.00001 per request

### Billing Alerts Setup
1. Set budget limits ($10-20 recommended)
2. Configure email notifications
3. Monitor usage in Google Cloud Console

## 🚧 Challenges Overcome

### 1. **Dependency Management Issues**
- **Problem**: Incorrect LangChain4j dependencies and version conflicts
- **Solution**: Aligned `langchain4j-core` and `langchain4j-vertex-ai-gemini` to version `0.36.2`

### 2. **API Changes in LangChain4j**
- **Problem**: Breaking changes in method signatures between versions
- **Solution**: Updated code to use `geminiChatModel.generate(UserMessage.from(input)).content().text()`

### 3. **Spring Boot Bean Configuration**
- **Problem**: `SimpleAgent` not recognized as Spring bean
- **Solution**: Added `@Service` annotation and proper dependency injection

### 4. **Google Cloud Authentication**
- **Problem**: Missing service account credentials and API permissions
- **Solution**: Created Docker Compose setup with Google Cloud CLI for authentication

### 5. **Docker Build Issues**
- **Problem**: Dockerfile not found (case sensitivity)
- **Solution**: Renamed `DockerFile` to `Dockerfile`

### 6. **Vertex AI API Not Enabled**
- **Problem**: `PERMISSION_DENIED` errors
- **Solution**: Enabled Vertex AI API in Google Cloud Console

### 7. **Billing Configuration**
- **Problem**: Complex billing alert setup
- **Solution**: Used "Project Billing Manager" role and checkbox-based interface

## 🔍 Troubleshooting

### Common Issues

1. **"Vertex AI API has not been used"**
   - Enable Vertex AI API in Google Cloud Console
   - Wait 2-3 minutes for propagation

2. **"Cannot connect to Docker daemon"**
   - Start Docker Desktop
   - Check Docker daemon status

3. **"Service account key file not found"**
   - Ensure `polyagent-service-account.json` is in `gemini_json/` folder
   - Check file permissions

4. **"500 Internal Server Error"**
   - Check Docker logs: `docker-compose logs polyagent`
   - Verify Google Cloud authentication

### Debug Commands

```bash
# Check container status
docker ps

# View application logs
docker-compose logs polyagent

# Check Google Cloud authentication
docker-compose exec gcloud-setup gcloud auth list

# Test API endpoints
curl -v http://localhost:8080/api/agent/test
```

## 🛡️ Security

- Service account credentials are mounted as volumes (not embedded in image)
- `.env` file is gitignored
- `gemini_json/` folder is gitignored
- Environment variables used for sensitive configuration

## 📈 Monitoring

- **Health Check**: `GET /api/agent/test`
- **Actuator Endpoints**: Available at `/actuator`
- **Google Cloud Monitoring**: Built-in usage tracking
- **Billing Alerts**: Email notifications for budget thresholds

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Docker Compose
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- **LangChain4j** for Java AI framework
- **Google Vertex AI** for Gemini models
- **Spring Boot** for application framework
- **Docker** for containerization

---

**Note**: This project uses experimental Gemini 2.0 Flash model which is currently free. Monitor Google Cloud pricing for future changes.
