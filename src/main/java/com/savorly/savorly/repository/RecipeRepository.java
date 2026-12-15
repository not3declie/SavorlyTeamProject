package com.savorly.savorly.repository;

import com.savorly.savorly.model.Recipe;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.EntityGraph;

import java.util.List;
import java.util.Optional;

public interface RecipeRepository
        extends JpaRepository<Recipe, Integer> {

    @Override
    @EntityGraph(attributePaths = {"ingredients", "ingredients.product"})
    List<Recipe> findAll();

    @Override
    @EntityGraph(attributePaths = {"ingredients", "ingredients.product"})
    Optional<Recipe> findById(Integer id);

    @EntityGraph(attributePaths = {"ingredients", "ingredients.product"})
    List<Recipe> findByNameContainingIgnoreCase(String name);

    @EntityGraph(attributePaths = {"ingredients", "ingredients.product"})
    List<Recipe> findByCategoryIgnoreCase(String category);

    @EntityGraph(attributePaths = {"ingredients", "ingredients.product"})
    List<Recipe> findByTasteIgnoreCase(String taste);

    @EntityGraph(attributePaths = {
            "ingredients",
            "ingredients.product"
    })
    List<Recipe> findByIdIn(List<Integer> ids);
}
