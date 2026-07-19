package com.grace.church.web.dto;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class PostDtos {
	private PostDtos() {
	}

	public record PostRequest(
			@NotBlank @Size(max = 200) String title,
			@NotBlank String content,
			List<String> imageUrls) {
	}

	public record PostSummaryResponse(
			Long id,
			String boardType,
			String title,
			String authorName,
			Long authorId,
			int viewCount,
			Instant createdAt,
			String thumbnailUrl) {
	}

	public record PostDetailResponse(
			Long id,
			String boardType,
			String title,
			String content,
			String authorName,
			Long authorId,
			int viewCount,
			List<String> imageUrls,
			Instant createdAt,
			Instant updatedAt) {
	}

	public record PostPageResponse(
			List<PostSummaryResponse> posts,
			int page,
			int totalPages,
			long totalElements) {
	}

	public record ImageUploadResponse(String imageUrl) {
	}
}
