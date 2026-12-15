package com.savorly.savorly.repository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class FavoriteRepository {

    private final JdbcTemplate jdbcTemplate;

    public FavoriteRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void addFavorite(Integer userId, Integer recipeId) {
        jdbcTemplate.update("""
            INSERT INTO user_favorites (user_id, recipe_id)
            VALUES (?, ?)
            ON CONFLICT (user_id, recipe_id) DO NOTHING
            """, userId, recipeId);
    }

    public void removeFavorite(Integer userId, Integer recipeId) {
        jdbcTemplate.update("""
            DELETE FROM user_favorites
            WHERE user_id = ? AND recipe_id = ?
            """, userId, recipeId);
    }

    public List<Integer> findFavoriteIds(Integer userId) {
        return jdbcTemplate.queryForList("""
            SELECT recipe_id
            FROM user_favorites
            WHERE user_id = ?
            ORDER BY created_at DESC
            """, Integer.class, userId);
    }

    public boolean isFavorite(Integer userId, Integer recipeId) {
        Boolean result = jdbcTemplate.queryForObject("""
            SELECT EXISTS (
                SELECT 1
                FROM user_favorites
                WHERE user_id = ? AND recipe_id = ?
            )
            """, Boolean.class, userId, recipeId);

        return Boolean.TRUE.equals(result);
    }
}
