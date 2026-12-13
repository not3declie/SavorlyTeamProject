package com.savorly.savorly.controller;

import com.savorly.savorly.model.Recipe;
import com.savorly.savorly.service.RecipeService;

import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/recipes")
public class RecipeController {

    private final RecipeService service;

    public RecipeController(RecipeService service) {
        this.service = service;
    }

    @GetMapping
    public List<Recipe> getAllRecipes() {
        return service.getAllRecipes();
    }

    @GetMapping("/{id}")
    public Recipe getRecipeById(@PathVariable("id") Integer id) {
        return service.getRecipeById(id);
    }

    @GetMapping("/search")
    public List<Recipe> searchRecipes(
            @RequestParam("name") String name) {

        return service.searchRecipes(name);
    }

    @GetMapping("/category")
    public List<Recipe> getByCategory(
            @RequestParam("category") String category) {

        return service.getByCategory(category);
    }

    @GetMapping("/taste")
    public List<Recipe> getByTaste(
            @RequestParam("taste") String taste) {

        return service.getByTaste(taste);
    }
}
