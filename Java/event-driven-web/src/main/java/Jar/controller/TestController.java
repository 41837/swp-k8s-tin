package Jar.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Map;

@RestController
public class TestController {

    private static final Logger logger = LoggerFactory.getLogger(TestController.class);

    @GetMapping("/api/test")
    public Map<String, String> test() {

        logger.info("API /api/test was called");

        return Map.of(
            "status", "success",
            "message", "Spring Boot API working"
        );
    }
}