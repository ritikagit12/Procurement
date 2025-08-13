//package com.example.dao;
//
//import org.springframework.jdbc.core.JdbcTemplate;
//import javax.sql.DataSource;
//import java.util.List;
//import java.util.Map;
//
//public class DataDao {
//
//    private final JdbcTemplate jdbcTemplate;
//
//    public DataDao(DataSource dataSource) {
//        this.jdbcTemplate = new JdbcTemplate(dataSource);
//    }
//
//    public List<Map<String, Object>> fetchStockSummary(String plNo, String zone, String description) {
//        // Null ko empty string bana do
//        plNo = (plNo == null) ? "" : plNo.trim();
//        zone = (zone == null) ? "" : zone.trim();
//        description = (description == null) ? "" : description.trim();
//
//        String sql = "SELECT " +
//                "a.pl_no, " +
//                "immis.unit(a.nlu) AS nlu, " +
//                "b.des AS sdes, " +
//                "ROUND(SUM(NVL(a.bar, 0)) / COUNT(*), 2) AS avg_bar, " +
//                "SUM(NVL(a.aac, 0)) AS tot_aac, " +
//                "ROUND(ROUND(SUM(NVL(a.bar, 0)) / COUNT(*), 2) * SUM(NVL(a.aac, 0)), 2) AS aac_value " +
//                "FROM immis.mmm_stock a " +
//                "JOIN immis.mmm_item b ON b.rly = a.rly AND b.pl_no = a.pl_no " +
//                "WHERE a.rly = ? " +
//                "AND a.pl_no LIKE ? " +
//                "AND b.des LIKE ? " +
//                "GROUP BY a.pl_no, b.des, a.nlu";
//
//        return jdbcTemplate.queryForList(
//                sql,
//                zone,
//                plNo + "%",
//                "%" + description + "%"
//        );
//    }


//dummy
package com.example.dao;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DataDao {

    public DataDao(Object ignored) {
        // Ignored DataSource for dummy mode
    }

    public List<Map<String, Object>> fetchStockSummary(String plNo, String zone, String description) {
        List<Map<String, Object>> list = new ArrayList<>();

        Map<String, Object> row1 = new HashMap<>();
        row1.put("pl_no", "12345678");
        row1.put("nlu", "PCS");
        row1.put("sdes", "Steel Bolt 10mm");
        row1.put("avg_bar", 12.50);
        row1.put("tot_aac", 100);
        row1.put("aac_value", 1250.00);
        list.add(row1);

        Map<String, Object> row2 = new HashMap<>();
        row2.put("pl_no", "87654321");
        row2.put("nlu", "KG");
        row2.put("sdes", "Copper Wire 1mm");
        row2.put("avg_bar", 8.75);
        row2.put("tot_aac", 50);
        row2.put("aac_value", 437.50);
        list.add(row2);

        return list;
    }
}

//}
