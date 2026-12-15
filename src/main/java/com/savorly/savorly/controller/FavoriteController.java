package com.savorly.savorly.controller;

import com.savorly.savorly.model.Recipe;
import com.savorly.savorly.service.FavoriteService;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.security.Principal;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/favorites")
public class FavoriteController {

    private final FavoriteService favoriteService;

    public FavoriteController(FavoriteService favoriteService) {
        this.favoriteService = favoriteService;
    }

    @GetMapping
    public List<Recipe> getFavorites(Principal principal) {
        return favoriteService.getFavorites(
                principal.getName()
        );
    }

    @GetMapping("/ids")
    public List<Integer> getFavoriteIds(Principal principal) {
        return favoriteService.getFavoriteIds(
                principal.getName()
        );
    }

    @GetMapping("/{recipeId}")
    public Map<String, Boolean> isFavorite(
            @PathVariable("recipeId") Integer recipeId,
            Principal principal
    ) {
        return Map.of(
                "favorite",
                favoriteService.isFavorite(
                        principal.getName(),
                        recipeId
                )
        );
    }

    @PostMapping("/{recipeId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void addFavorite(
            @PathVariable("recipeId") Integer recipeId,
            Principal principal
    ) {
        favoriteService.addFavorite(
                principal.getName(),
                recipeId
        );
    }

    @DeleteMapping("/{recipeId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void removeFavorite(
            @PathVariable("recipeId") Integer recipeId,
            Principal principal
    ) {
        favoriteService.removeFavorite(
                principal.getName(),
                recipeId
        );
    }
}
