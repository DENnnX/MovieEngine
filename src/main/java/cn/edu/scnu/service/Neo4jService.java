package cn.edu.scnu.service;

import java.util.List;
import java.util.Map;

/**
 * Neo4j 关系图谱服务接口
 */
public interface Neo4jService {

    /**
     * 从 MySQL 同步主创和电影数据到 Neo4j
     */
    void syncFromMySQL();

    /**
     * 查询某主创的关系图谱数据（节点 + 边），用于 ECharts 可视化
     * @return { nodes: [...], links: [...] }
     */
    Map<String, Object> getCelebrityGraphData(Long celebrityId);
}
