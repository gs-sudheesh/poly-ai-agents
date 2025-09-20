package com.ai.polyagent.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.ai.polyagent.agent.SimpleAgent;

@RestController
@RequestMapping("/api/agent")
public class AgentController {
    
    private final SimpleAgent simpleAgent;

    public AgentController(SimpleAgent simpleAgent) {
        this.simpleAgent = simpleAgent;
    }

    @GetMapping("/test")
    public ResponseEntity<String> test() {
        return ResponseEntity.ok("Controller is working!");
    }

    @PostMapping("/ask")
    public ResponseEntity<String> askAgent(@RequestBody String input) {
        return ResponseEntity.ok(simpleAgent.generateResponse(input));
    }
}
