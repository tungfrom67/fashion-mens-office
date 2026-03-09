package com.tung.fashionoffice.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
                .authorizeHttpRequests((requests) -> requests
                        .anyRequest().permitAll()  // Cho phép tất cả request mà không cần auth (tạm thời)
                )
                .csrf(csrf -> csrf.disable());  // Tắt CSRF tạm để test POST/PUT sau

        return http.build();
    }
}