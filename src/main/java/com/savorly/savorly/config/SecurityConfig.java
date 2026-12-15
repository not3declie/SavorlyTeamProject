package com.savorly.savorly.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import org.springframework.http.HttpMethod;

import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.HttpStatusEntryPoint;

import org.springframework.http.HttpStatus;
import org.springframework.security.web.authentication.LoginUrlAuthenticationEntryPoint;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http
    ) throws Exception {

        http
                .authorizeHttpRequests(auth -> auth

                        .requestMatchers(
                                "/",
                                "/mainpage.html",
                                "/auth",
                                "/auth.html",
                                "/favicon.ico",
                                "/images/**",
                                "/css/**",
                                "/js/**",
                                "/*.css",
                                "/*.js",
                                "/error",
                                "/products",
                                "/recipes.html",
                                "/recipes",
                                "/catalog.html"
                        ).permitAll()

                        .requestMatchers(
                                HttpMethod.GET,
                                "/api/products/**",
                                "/api/recipes/**",
                                "/api/auth/csrf"
                        ).permitAll()

                        .requestMatchers(
                                HttpMethod.POST,
                                "/api/auth/register",
                                "/api/auth/login"
                        ).permitAll()

                        .requestMatchers(
                                "/profile",
                                "/profile.html",
                                "/api/auth/me",
                                "/api/favorites/**"
                        ).authenticated()

                        .anyRequest().authenticated()
                )

                .formLogin(form -> form

                        .loginPage("/auth")

                        .loginProcessingUrl("/api/auth/login")

                        .usernameParameter("email")
                        .passwordParameter("password")

                        .successHandler((request, response, authentication) -> {
                            response.setStatus(200);
                            response.setContentType("application/json");
                            response.getWriter().write(
                                    "{\"message\":\"Login successful\"}"
                            );
                        })

                        .failureHandler((request, response, exception) -> {
                            response.setStatus(401);
                            response.setContentType("application/json");
                            response.getWriter().write(
                                    "{\"message\":\"Invalid email or password\"}"
                            );
                        })

                        .permitAll()
                )

                .logout(logout -> logout

                        .logoutUrl("/api/auth/logout")

                        .invalidateHttpSession(true)

                        .clearAuthentication(true)

                        .deleteCookies("JSESSIONID")

                        .logoutSuccessHandler(
                                (request, response, authentication) -> {
                                    response.setStatus(200);
                                    response.setContentType("application/json");
                                    response.getWriter().write(
                                            "{\"message\":\"Logout successful\"}"
                                    );
                                }
                        )
                )

                .exceptionHandling(exceptions -> exceptions

                        .defaultAuthenticationEntryPointFor(
                                new LoginUrlAuthenticationEntryPoint("/auth"),
                                PathPatternRequestMatcher.withDefaults()
                                        .matcher("/profile")
                        )

                        .defaultAuthenticationEntryPointFor(
                                new LoginUrlAuthenticationEntryPoint("/auth"),
                                PathPatternRequestMatcher.withDefaults()
                                        .matcher("/profile.html")
                        )

                        .defaultAuthenticationEntryPointFor(
                                new HttpStatusEntryPoint(HttpStatus.UNAUTHORIZED),
                                PathPatternRequestMatcher.withDefaults()
                                        .matcher("/api/**")
                        )
                );

        return http.build();
    }
}
