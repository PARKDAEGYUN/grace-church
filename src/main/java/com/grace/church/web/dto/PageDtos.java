package com.grace.church.web.dto;

import java.time.Instant;
import java.util.List;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class PageDtos {

	private PageDtos() {
	}

	public record PageResponse(String slug, String title, String bodyHtml, Instant updatedAt) {
	}

	public record PageSummary(String slug, String title, String group) {
	}

	public record PageUpdateRequest(
			@NotBlank(message = "제목을 입력하세요.")
			@Size(max = 200)
			String title,
			@NotBlank(message = "내용을 입력하세요.")
			String bodyHtml) {
	}

	public record PageListResponse(List<PageSummary> pages) {
	}
}
