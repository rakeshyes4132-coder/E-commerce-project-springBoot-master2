package com.jtspringproject.JtSpringProject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ErrorController {

    @GetMapping("/403")
    public String accessDenied() {
        return "403"; 
    }
}
// Activity generated on 2025-09-16 16:52:26
// Activity generated on 2025-09-16 16:53:22








// Activity generated on 2025-09-17 14:45:35
// Activity generated on 2025-09-17 14:45:54




