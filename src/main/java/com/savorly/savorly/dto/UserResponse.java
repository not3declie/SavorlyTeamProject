package com.savorly.savorly.dto;

import com.savorly.savorly.model.User;
import java.time.Instant;

public record UserResponse( // повертає інформацію про юезра з бекенду на фронтенд
        Integer id,
        String username,
        String email,
        String role,
        Instant createdAt
) {
    public static UserResponse from(User user) {
        return new UserResponse(
                user.getId(),
                user.getUsername(),
                user.getEmail(),
                user.getRole(),
                user.getCreatedAt()
        );
    }
}