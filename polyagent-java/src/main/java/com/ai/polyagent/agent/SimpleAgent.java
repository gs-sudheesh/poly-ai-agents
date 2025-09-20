package com.ai.polyagent.agent;

import dev.langchain4j.model.vertexai.VertexAiGeminiChatModel;
import dev.langchain4j.data.message.UserMessage;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class SimpleAgent {
    private final VertexAiGeminiChatModel geminiChatModel;

    public SimpleAgent(@Value("${langchain4j.vertex-ai.gemini.project-id}") String projectId, 
                       @Value("${langchain4j.vertex-ai.gemini.model-name}") String modelName,
                       @Value("${langchain4j.vertex-ai.gemini.location}") String location) {
        this.geminiChatModel = VertexAiGeminiChatModel.builder()
            .project(projectId)
            .modelName(modelName)
            .location(location)
            .build();
    }

    public String generateResponse(String input) {
        return geminiChatModel.generate(UserMessage.from(input)).content().text();
    }
}
