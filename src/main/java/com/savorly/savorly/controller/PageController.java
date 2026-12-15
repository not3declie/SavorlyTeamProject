package com.savorly.savorly.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    @GetMapping("/")
    public String mainPage() {
        return "forward:/mainpage.html";
    }

    @GetMapping("/auth")
    public String authPage() {
        return "forward:/auth.html";
    }

    @GetMapping("/products")
    public String productsPage() {
        return "forward:/recipes.html";
    }

    @GetMapping("/profile")
    public String profilePage() {
        return "forward:/profile.html";
    }

    @GetMapping("/recipes")
    public String recpiesPage() {
        return "forward:/catalog.html";
    }
}
