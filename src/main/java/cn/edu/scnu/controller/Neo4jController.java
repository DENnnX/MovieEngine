package cn.edu.scnu.controller;

import cn.edu.scnu.repository.CelebrityNodeRepository;
import cn.edu.scnu.service.Neo4jService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * Neo4j 关系图谱控制器
 */
@Controller
@RequestMapping("/api/neo4j")
@RequiredArgsConstructor
public class Neo4jController {

    private final Neo4jService neo4jService;
    private final CelebrityNodeRepository celebrityNodeRepository;

    /**
     * 同步 MySQL 数据到 Neo4j（手动触发）
     */
    @PostMapping("/sync")
    @ResponseBody
    public Map<String, Object> sync() {
        try {
            neo4jService.syncFromMySQL();
            return Map.of("success", true, "message", "数据同步完成");
        } catch (Exception e) {
            return Map.of("success", false, "message", "同步失败: " + e.getMessage());
        }
    }

    /**
     * 获取某主创的关系图谱数据（JSON，供 ECharts graph 使用）
     */
    @GetMapping("/celebrity/{id}/relations")
    @ResponseBody
    public Map<String, Object> celebrityRelations(@PathVariable Long id) {
        try {
            return neo4jService.getCelebrityGraphData(id);
        } catch (Exception e) {
            return Map.of("nodes", List.of(), "links", List.of(),
                    "error", e.getClass().getSimpleName() + ": " + e.getMessage());
        }
    }

    /**
     * 诊断：返回 Neo4j 中的节点和关系统计
     */
    @GetMapping("/status")
    @ResponseBody
    public Map<String, Object> status() {
        try {
            long celebCount = celebrityNodeRepository.countAll();
            return Map.of("success", true, "celebrityCount", celebCount);
        } catch (Exception e) {
            return Map.of("success", false, "error", e.getMessage());
        }
    }
}
