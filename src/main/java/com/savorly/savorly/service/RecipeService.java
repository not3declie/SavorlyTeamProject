package com.savorly.savorly.service;

import com.savorly.savorly.model.Recipe;
import com.savorly.savorly.repository.RecipeRepository;

import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.util.List;

@Service
public class RecipeService {

    private final RecipeRepository repository;

    public RecipeService(RecipeRepository repository) {
        this.repository = repository;
    }

    public List<Recipe> getAllRecipes() {
        return repository.findAll();
    }

    public Recipe getRecipeById(Integer id) {
        return repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Recipe not found"
                ));
    }

    public List<Recipe> searchRecipes(String name) {
        return repository.findByNameContainingIgnoreCase(name);
    }

    public List<Recipe> getByCategory(String category) {
        return repository.findByCategoryIgnoreCase(category);
    }

    public List<Recipe> getByTaste(String taste) {
        return repository.findByTasteIgnoreCase(taste);
    }
}