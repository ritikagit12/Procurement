package com.example.controller;

import com.example.dao.DataDao;
import com.example.dao.ZoneDao;
import com.example.model.Zone;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class DataController {

    @Autowired
    private DataDao dataDao;

    @Autowired
    private ZoneDao zoneDao;

    @GetMapping("/stock-summary")
    public String getStockSummary(
            @RequestParam(name = "plNo", required = false) String plNoParam,
            @RequestParam(name = "zone", required = false) String zoneParam,
            @RequestParam(name = "description", required = false) String descriptionParam,
            Model model,
            HttpSession session) {

        // ✅ Always load zones
        List<Zone> zones = zoneDao.getZones();
        model.addAttribute("zones", zones);

        // Session se lo agar params empty hain
        String plNo = (plNoParam != null && !plNoParam.isEmpty())
                ? plNoParam : (String) session.getAttribute("plNo");
        String zone = (zoneParam != null && !zoneParam.isEmpty())
                ? zoneParam : (String) session.getAttribute("zone");
        String description = (descriptionParam != null && !descriptionParam.isEmpty())
                ? descriptionParam : (String) session.getAttribute("description");

        // Ab session clear kar do taaki refresh pe data na aaye
        session.removeAttribute("plNo");
        session.removeAttribute("zone");
        session.removeAttribute("description");

        // Agar tino available hain tabhi query chalao
        if (plNo != null && !plNo.isEmpty()
                && zone != null && !zone.isEmpty()
                && description != null && !description.isEmpty()) {

            List<Map<String, Object>> summary =
                    dataDao.fetchStockSummary(plNo, zone, description);
            model.addAttribute("summary", summary);
            model.addAttribute("plNo", plNo);
            model.addAttribute("zone", zone);
            model.addAttribute("description", description);
        }

        return "index"; // JSP ka naam
    }

    @PostMapping("/stock-summary")
    public String postStockSummary(
            @RequestParam("plNo") String plNo,
            @RequestParam("zone") String zone,
            @RequestParam("description") String description,
            HttpSession session) {

        // Save form data in session
        session.setAttribute("plNo", plNo);
        session.setAttribute("zone", zone);
        session.setAttribute("description", description);

        // Redirect to GET
        return "redirect:/stock-summary";
    }
}
