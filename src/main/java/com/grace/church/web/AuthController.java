package com.grace.church.web;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.grace.church.global.GlobalExceptionHandler.ApiResponse;
import com.grace.church.service.AuthService;
import com.grace.church.web.dto.AuthDtos.LoginRequest;
import com.grace.church.web.dto.AuthDtos.MemberResponse;
import com.grace.church.web.dto.AuthDtos.RegisterRequest;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

	private final AuthService authService;

	@PostMapping("/register")
	public ApiResponse<MemberResponse> register(@RequestBody @Valid RegisterRequest request) {
		return ApiResponse.ok(authService.register(request));
	}

	@PostMapping("/login")
	public ApiResponse<MemberResponse> login(@RequestBody @Valid LoginRequest request, HttpSession session) {
		return ApiResponse.ok(authService.login(request, session));
	}

	@PostMapping("/logout")
	public ApiResponse<Void> logout(HttpSession session) {
		authService.logout(session);
		return ApiResponse.ok(null);
	}

	@GetMapping("/me")
	public ApiResponse<MemberResponse> me(HttpSession session) {
		return ApiResponse.ok(authService.me(session));
	}
}
