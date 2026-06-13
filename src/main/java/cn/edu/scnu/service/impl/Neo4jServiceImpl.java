package cn.edu.scnu.service.impl;

import cn.edu.scnu.entity.*;
import cn.edu.scnu.mapper.CelebrityMapper;
import cn.edu.scnu.mapper.MovieCelebrityMapper;
import cn.edu.scnu.mapper.MovieMapper;
import cn.edu.scnu.repository.CelebrityNodeRepository;
import cn.edu.scnu.service.Neo4jService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.neo4j.core.Neo4jClient;
import org.springframework.stereotype.Service;

import jakarta.annotation.PostConstruct;
import java.util.*;

/**
 * Neo4j 关系图谱服务实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class Neo4jServiceImpl implements Neo4jService {

    private final CelebrityMapper celebrityMapper;
    private final MovieMapper movieMapper;
    private final MovieCelebrityMapper movieCelebrityMapper;
    private final CelebrityNodeRepository celebrityNodeRepository;
    private final Neo4jClient neo4jClient;

    /**
     * 应用启动时自动同步 MySQL → Neo4j
     * 如果 Neo4j 未启动，不影响项目正常运行
     */
    @PostConstruct
    public void init() {
        try {
            syncFromMySQL();
        } catch (Exception e) {
            log.warn("Neo4j 自动同步失败（Neo4j 可能未启动）: {}", e.getMessage());
            log.info("可稍后手动触发同步: POST /api/neo4j/sync");
        }
    }

    @Override
    public void syncFromMySQL() {
        log.info("开始同步 MySQL 数据到 Neo4j...");

        // 清空 Neo4j 旧数据
        neo4jClient.query("MATCH (n) DETACH DELETE n").run();
        log.info("Neo4j 旧数据已清空");

        // 同步电影节点
        List<Movie> movies = movieMapper.selectList(null);
        for (Movie m : movies) {
            neo4jClient.query(
                    "CREATE (m:Movie {id: $id, title: $title, score: $score, coverUrl: $coverUrl})")
                    .bind(m.getId()).to("id")
                    .bind(m.getTitle()).to("title")
                    .bind(m.getScore() != null ? m.getScore().doubleValue() : 0.0).to("score")
                    .bind(m.getCoverUrl() != null ? m.getCoverUrl() : "").to("coverUrl")
                    .run();
        }
        log.info("同步电影节点完成，共 {} 部", movies.size());

        // 同步主创节点
        List<Celebrity> celebrities = celebrityMapper.selectList(null);
        for (Celebrity c : celebrities) {
            neo4jClient.query(
                    "CREATE (c:Celebrity {id: $id, name: $name, avatar: $avatar, gender: $gender})")
                    .bind(c.getId()).to("id")
                    .bind(c.getName()).to("name")
                    .bind(c.getAvatar() != null ? c.getAvatar() : "").to("avatar")
                    .bind(c.getGender() != null ? c.getGender() : 0).to("gender")
                    .run();
        }
        log.info("同步主创节点完成，共 {} 位", celebrities.size());

        // 同步关系：ACTED_IN / DIRECTED
        List<MovieCelebrity> relations = movieCelebrityMapper.selectList(null);
        int actedCount = 0, directedCount = 0;
        for (MovieCelebrity mc : relations) {
            String relType = mc.getRoleType() == 2 ? "DIRECTED" : "ACTED_IN";
            neo4jClient.query(
                    "MATCH (c:Celebrity {id: $cId}), (m:Movie {id: $mId}) " +
                    "CREATE (c)-[r:" + relType + "]->(m) RETURN r")
                    .bind(mc.getCelebrityId()).to("cId")
                    .bind(mc.getMovieId()).to("mId")
                    .fetch().first();
            if (mc.getRoleType() == 2) directedCount++;
            else actedCount++;
        }
        log.info("同步关系完成：ACTED_IN {} 条，DIRECTED {} 条", actedCount, directedCount);

        // 验证同步结果
        try {
            Long celebCount = celebrityNodeRepository.countAll();
            log.info("Neo4j 验证：Celebrity 节点 {} 个", celebCount);
        } catch (Exception e) {
            log.warn("Neo4j 验证查询失败: {}", e.getMessage());
        }

        log.info("Neo4j 数据同步全部完成！");
    }

    @Override
    public Map<String, Object> getCelebrityGraphData(Long celebrityId) {
        // 用 Neo4jClient 直接查询，避免实体映射问题
        // 查询该主创的电影
        List<Map<String, Object>> movieData = new ArrayList<>(neo4jClient.query(
                "MATCH (c:Celebrity {id: $cid})-[:ACTED_IN|DIRECTED]->(m:Movie) " +
                "RETURN m.id AS movieId, m.title AS title")
                .bind(celebrityId).to("cid")
                .fetch().all());

        // 查询合作过的其他主创
        List<Map<String, Object>> coData = new ArrayList<>(neo4jClient.query(
                "MATCH (c:Celebrity {id: $cid})-[:ACTED_IN|DIRECTED]->(m:Movie)" +
                "<-[:ACTED_IN|DIRECTED]-(other:Celebrity) " +
                "WHERE c <> other RETURN DISTINCT other.id AS celebId, other.name AS name")
                .bind(celebrityId).to("cid")
                .fetch().all());

        // 构建 ECharts graph 数据结构
        List<Map<String, Object>> nodes = new ArrayList<>();
        List<Map<String, Object>> links = new ArrayList<>();
        Set<Long> addedNodeIds = new HashSet<>();

        // 中心节点：当前主创（从 MySQL 读取）
        Celebrity center = celebrityMapper.selectById(celebrityId);
        if (center != null) {
            nodes.add(nodeMap("c_" + center.getId(), center.getName(), 0, 50));
            addedNodeIds.add(center.getId());
        }

        // 电影节点 + 与中心主创的连线
        for (Map<String, Object> row : movieData) {
            Long movieId = toLong(row.get("movieId"));
            String title = (String) row.get("title");
            if (movieId == null) continue;
            if (!addedNodeIds.contains(movieId)) {
                nodes.add(nodeMap("m_" + movieId, title, 2, 30));
                addedNodeIds.add(movieId);
            }
            links.add(linkMap("c_" + celebrityId, "m_" + movieId, "参演/执导"));
        }

        // 合作主创节点 + 与共同电影的连线
        for (Map<String, Object> row : coData) {
            Long otherId = toLong(row.get("celebId"));
            String otherName = (String) row.get("name");
            if (otherId == null || otherId.equals(celebrityId)) continue;
            if (!addedNodeIds.contains(otherId)) {
                nodes.add(nodeMap("c_" + otherId, otherName, 1, 35));
                addedNodeIds.add(otherId);
            }
            // 查询该合作主创的电影，找到与中心主创共同参演的电影
            List<Map<String, Object>> otherMovies = new ArrayList<>(neo4jClient.query(
                    "MATCH (c:Celebrity {id: $oid})-[:ACTED_IN|DIRECTED]->(m:Movie) RETURN m.id AS movieId")
                    .bind(otherId).to("oid")
                    .fetch().all());
            for (Map<String, Object> mRow : otherMovies) {
                Long mId = toLong(mRow.get("movieId"));
                if (mId != null && addedNodeIds.contains(mId)) {
                    links.add(linkMap("c_" + otherId, "m_" + mId, "合作"));
                }
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("nodes", nodes);
        result.put("links", links);
        result.put("categories", List.of(
                Map.of("name", "当前主创"),
                Map.of("name", "合作主创"),
                Map.of("name", "电影")
        ));
        return result;
    }

    /** Neo4j 返回的 Long 可能是 Integer，统一转换 */
    private Long toLong(Object val) {
        if (val instanceof Long) return (Long) val;
        if (val instanceof Integer) return ((Integer) val).longValue();
        if (val instanceof Number) return ((Number) val).longValue();
        return null;
    }

    /** 构建节点 Map，null 值安全 */
    private Map<String, Object> nodeMap(String id, String name, int category, int symbolSize) {
        Map<String, Object> map = new HashMap<>();
        map.put("id", id);
        map.put("name", name != null ? name : "未知");
        map.put("category", category);
        map.put("symbolSize", symbolSize);
        return map;
    }

    /** 构建连线 Map */
    private Map<String, Object> linkMap(String source, String target, String value) {
        Map<String, Object> map = new HashMap<>();
        map.put("source", source);
        map.put("target", target);
        map.put("value", value);
        return map;
    }
}
