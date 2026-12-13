package com.savorly.savorly.model;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class RecipeIngredientId implements Serializable {

    @Column(name = "recipe_id")
    private Integer recipeId;

    @Column(name = "product_id")
    private Integer productId;

    public RecipeIngredientId() {
    }

    public RecipeIngredientId(Integer recipeId, Integer productId) {
        this.recipeId = recipeId;
        this.productId = productId;
    }

    public Integer getRecipeId() {
        return recipeId;
    }

    public Integer getProductId() {
        return productId;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;

        if (!(o instanceof RecipeIngredientId other)) {
            return false;
        }

        return Objects.equals(recipeId, other.recipeId)
                && Objects.equals(productId, other.productId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(recipeId, productId);
    }
}
