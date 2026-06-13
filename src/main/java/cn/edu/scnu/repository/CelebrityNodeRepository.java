package cn.edu.scnu.repository;

import cn.edu.scnu.entity.CelebrityNode;
import org.springframework.data.neo4j.repository.Neo4jRepository;
import org.springframework.data.neo4j.repository.query.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Neo4j 主创节点仓库
 */
@Repository
public interface CelebrityNodeRepository extends Neo4jRepository<CelebrityNode, Long> {

    /**
     * 统计 Celebrity 节点总数
     */
    @Query("MATCH (c:Celebrity) RETURN count(c)")
    long countAll();
}
