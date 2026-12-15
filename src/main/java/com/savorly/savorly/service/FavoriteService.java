package com.savorly.savorly.service;

import com.savorly.savorly.model.Recipe;
import com.savorly.savorly.model.User;
import com.savorly.savorly.repository.FavoriteRepository;
import com.savorly.savorly.repository.RecipeRepository;
import com.savorly.savorly.repository.UserRepository;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
public class FavoriteService {

    private final FavoriteRepository favoriteRepository;
    private final RecipeRepository recipeRepository;
    private final UserRepository userRepository;

    public FavoriteService(
            FavoriteRepository favoriteRepository,
            RecipeRepository recipeRepository,
            UserRepository userRepository
    ) {
        this.favoriteRepository = favoriteRepository;
        this.recipeRepository = recipeRepository;
        this.userRepository = userRepository;
    }

    private Integer getUserId(String email) {
        User user = userRepository
                .findByEmailIgnoreCase(email)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "User not found"
                ));

        return user.getId();
    }

    public void addFavorite(String email, Integer recipeId) {

        if (!recipeRepository.existsById(recipeId)) {
            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Recipe not found"
            );
        }

        favoriteRepository.addFavorite(
                getUserId(email),
                recipeId
        );
    }

    public void removeFavorite(String email, Integer recipeId) {
        favoriteRepository.removeFavorite(
                getUserId(email),
                recipeId
        );
    }

    public List<Integer> getFavoriteIds(String email) {
        return favoriteRepository.findFavoriteIds(
                getUserId(email)
        );
    }

    public List<Recipe> getFavorites(String email) {

        List<Integer> ids = getFavoriteIds(email);

        if (ids.isEmpty()) {
            return List.of();
        }

        Map<Integer, Recipe> recipes = recipeRepository
                .findByIdIn(ids)
                .stream()
                .collect(Collectors.toMap(
                        Recipe::getId,
                        Function.identity()
                ));

        return ids.stream()
                .filter(recipes::containsKey)
                .map(recipes::get)
                .toList();
    }

    public boolean isFavorite(String email, Integer recipeId) {
        return favoriteRepository.isFavorite(
                getUserId(email),
                recipeId
        );
    }
}
