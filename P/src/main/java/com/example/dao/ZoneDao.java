//package com.example.dao;
//
//import com.example.model.Zone;
//import org.springframework.jdbc.core.JdbcTemplate;
//import org.springframework.jdbc.core.RowMapper;
//import javax.sql.DataSource;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.util.List;
//
//public class ZoneDao {
//
//    private JdbcTemplate jdbcTemplate;
//
//    public ZoneDao(DataSource dataSource) {
//        this.jdbcTemplate = new JdbcTemplate(dataSource);
//    }
//
//    public List<Zone> getZones() {
//        String sql = "SELECT DISTINCT ou_code, ou_name FROM bv1to1.ireps_org_units " +
//                     "WHERE ou_type = 2 AND ou_code <> 00 AND ou_code <> 99 AND org_code = '01' " +
//                     "AND ireps_acct_id IN (SELECT DISTINCT account_id FROM bv1to1.ireps_department_master " +
//                     "WHERE org_subunit_dept = '19' AND org_code = '01') ORDER BY ou_name";
//
//        return jdbcTemplate.query(sql, new RowMapper<Zone>() {
//            public Zone mapRow(ResultSet rs, int rowNum) throws SQLException {
//                Zone zone = new Zone();
//                zone.setOuCode(rs.getString("ou_code"));
//                zone.setOuName(rs.getString("ou_name"));
//                return zone;
//            }
//        });
//    	 
//    	}
//    
//    }

package com.example.dao;

import com.example.model.Zone;
import java.util.ArrayList;
import java.util.List;

public class ZoneDao {

    public ZoneDao(Object ignored) {
        // Ignored DataSource for dummy mode
    }

    public List<Zone> getZones() {
        List<Zone> zones = new ArrayList<>();

        Zone z1 = new Zone();
        z1.setOuCode("01");
        z1.setOuName("Northern Railway");
        zones.add(z1);

        Zone z2 = new Zone();
        z2.setOuCode("02");
        z2.setOuName("Western Railway");
        zones.add(z2);

        Zone z3 = new Zone();
        z3.setOuCode("03");
        z3.setOuName("Southern Railway");
        zones.add(z3);

        return zones;
    }
}
