package cn.edu.scnu.controller;

import cn.edu.scnu.entity.Movie;
import cn.edu.scnu.service.RankService;
import lombok.RequiredArgsConstructor;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@Controller
@RequestMapping("/rank")
@RequiredArgsConstructor
public class RankController {

    private final RankService rankService;

    @GetMapping
    public String rankPage(@RequestParam(defaultValue = "weekly") String type,
                           Model model) {
        List<Movie> movies = switch (type) {
            case "monthly" -> rankService.getMonthlyTop(50);
            case "all"     -> rankService.getAllTimeTop(50);
            case "score"   -> rankService.getTopByScore(50);
            default        -> rankService.getWeeklyTop(50);
        };

        model.addAttribute("movies", movies);
        model.addAttribute("type", type);
        return "rank/index";
    }

    @GetMapping("/export")
    public void exportExcel(@RequestParam(defaultValue = "all") String type,
                            HttpServletResponse response) throws IOException {
        List<Movie> movies = switch (type) {
            case "weekly"  -> rankService.getWeeklyTop(100);
            case "monthly" -> rankService.getMonthlyTop(100);
            case "score"   -> rankService.getTopByScore(100);
            default        -> rankService.getAllTimeTop(100);
        };

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment;filename=movie_rank.xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("电影排行榜");

        CellStyle headerStyle = workbook.createCellStyle();
        Font headerFont = workbook.createFont();
        headerFont.setBold(true);
        headerStyle.setFont(headerFont);

        String[] titles = switch (type) {
            case "weekly"  -> new String[]{"排名", "电影名称", "评分", "本周播放量", "地区", "是否VIP"};
            case "monthly" -> new String[]{"排名", "电影名称", "评分", "本月播放量", "地区", "是否VIP"};
            default        -> new String[]{"排名", "电影名称", "评分", "全部播放量", "地区", "是否VIP"};
        };

        Row header = sheet.createRow(0);
        for (int i = 0; i < titles.length; i++) {
            Cell cell = header.createCell(i);
            cell.setCellValue(titles[i]);
            cell.setCellStyle(headerStyle);
        }

        for (int i = 0; i < movies.size(); i++) {
            Movie m = movies.get(i);
            Row row = sheet.createRow(i + 1);
            row.createCell(0).setCellValue(i + 1);
            row.createCell(1).setCellValue(m.getTitle());
            row.createCell(2).setCellValue(m.getScore() != null ? m.getScore().doubleValue() : 0);
            long plays = switch (type) {
                case "weekly"  -> m.getWeeklyPlays()  != null ? m.getWeeklyPlays()  : 0;
                case "monthly" -> m.getMonthlyPlays() != null ? m.getMonthlyPlays() : 0;
                default        -> m.getPlayCount()    != null ? m.getPlayCount()    : 0;
            };
            row.createCell(3).setCellValue(plays);
            row.createCell(4).setCellValue(m.getRegion() != null ? m.getRegion() : "");
            row.createCell(5).setCellValue(m.getIsVip() == 1 ? "VIP" : "免费");
        }

        for (int i = 0; i < titles.length; i++) sheet.autoSizeColumn(i);
        workbook.write(response.getOutputStream());
        workbook.close();
    }
}
