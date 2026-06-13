package cn.edu.scnu.entity;

import lombok.Data;
import org.springframework.data.neo4j.core.schema.Id;
import org.springframework.data.neo4j.core.schema.Node;
import org.springframework.data.neo4j.core.schema.Property;

import java.math.BigDecimal;

/**
 * Neo4j 电影节点
 */
@Node("Movie")
@Data
public class MovieNode {

    @Id
    @Property("id")
    private Long id;

    private String title;

    private BigDecimal score;

    private String coverUrl;
}
