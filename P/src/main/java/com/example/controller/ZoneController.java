package com.example.controller;

import com.example.dao.ZoneDao;
import com.example.model.Zone;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class ZoneController {
	  @Autowired
	    private ZoneDao zoneDao;  
	   @GetMapping("/")
	    public String redirectToZones() {
	        return "redirect:/zones";
	    }

    @GetMapping("/zones")
    public String getZones(Model model) {
        List<Zone> zones = zoneDao.getZones();
        System.out.println("Zones fetched: " + zones.size());
        model.addAttribute("zones", zones);
        return "index"; // This will load /WEB-INF/views/index.jsp
    }
}
