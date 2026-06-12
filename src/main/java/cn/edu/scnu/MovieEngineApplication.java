package cn.edu.scnu;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.data.neo4j.Neo4jDataAutoConfiguration;

@SpringBootApplication(exclude = Neo4jDataAutoConfiguration.class)
public class MovieEngineApplication {

    public static void main(String[] args) {
        SpringApplication.run(MovieEngineApplication.class, args);
    }
}
