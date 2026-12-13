package com.savorly.savorly.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "recipe_ingredients")
public class RecipeIngredient {

    @EmbeddedId
    private RecipeIngredientId id;

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("recipeId")
    @JoinColumn(name = "recipe_id")
    private Recipe recipe;

    @ManyToOne
    @MapsId("productId")
    @JoinColumn(name = "product_id")
    private Product product;

    @Column(name = "quantity_grams", precision = 8, scale = 2)
    private BigDecimal quantityGrams;

    @Column(name = "is_optional")
    private boolean optional;

    public RecipeIngredient() {
    }

    public RecipeIngredientId getId() {
        return id;
    }

    public Recipe getRecipe() {
        return recipe;
    }

    public Product getProduct() {
        return product;
    }

    public BigDecimal getQuantityGrams() {
        return quantityGrams;
    }

    public boolean isOptional() {
        return optional;
    }
}