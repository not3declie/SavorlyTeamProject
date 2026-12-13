package com.savorly.savorly.dto;

import jakarta.validation.constraints.*;

public record RegisterRequest( //бере інформацію про користувача з фронтенду і повертає на бекенд

        @NotBlank
        @Size(min = 3, max = 50)
        String username,

        @NotBlank
        @Email
        @Size(max = 254)
        String email,

        @NotBlank
        @Size(min = 8, max = 72)
        String password,

        @NotBlank
        String confirmPassword

) {}