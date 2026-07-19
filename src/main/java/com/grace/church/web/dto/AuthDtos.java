package com.grace.church.web.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class AuthDtos {
	private AuthDtos() {
	}

	public record RegisterRequest(
			@NotBlank @Size(min = 4, max = 50) String username,
			@NotBlank @Size(min = 4, max = 50) String password,
			@NotBlank @Size(min = 2, max = 50) String displayName) {
	}

	public record LoginRequest(
			@NotBlank String username,
			@NotBlank String password) {
	}

	public record MemberResponse(
			Long id,
			String username,
			String displayName,
			String role) {
	}
}
