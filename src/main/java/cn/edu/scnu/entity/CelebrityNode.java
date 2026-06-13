package cn.edu.scnu.entity;

import lombok.Data;
import org.springframework.data.neo4j.core.schema.Id;
import org.springframework.data.neo4j.core.schema.Node;
import org.springframework.data.neo4j.core.schema.Property;
import org.springframework.data.neo4j.core.schema.Relationship;

import java.util.ArrayList;
import java.util.List;

/**
 * Neo4j 主创节点
 */
@Node("Celebrity")
@Data
public class CelebrityNode {

    @Id
    @Property("id")
    private Long id;

    private String name;

    private String avatar;

    private Integer gender;

    @Relationship(type = "ACTED_IN", direction = Relationship.Direction.OUTGOING)
    private List<MovieNode> actedMovies = new ArrayList<>();

    @Relationship(type = "DIRECTED", direction = Relationship.Direction.OUTGOING)
    private List<MovieNode> directedMovies = new ArrayList<>();
}
