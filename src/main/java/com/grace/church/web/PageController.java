package com.grace.church.web;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.grace.church.global.GlobalExceptionHandler.ApiResponse;
import com.grace.church.service.AuthService;
import com.grace.church.service.PageContentService;
import com.grace.church.web.dto.PageDtos.PageListResponse;
import com.grace.church.web.dto.PageDtos.PageResponse;
import com.grace.church.web.dto.PageDtos.PageUpdateRequest;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/pages")
@RequiredArgsConstructor
public class PageController {

	private final PageContentService pageContentService;
	private final AuthService authService;

	@GetMapping
	public ApiResponse<PageListResponse> list() {
		return ApiResponse.ok(pageContentService.list());
	}

	@GetMapping("/{slug}")
	public ApiResponse<PageResponse> get(@PathVariable String slug) {
		return ApiResponse.ok(pageContentService.get(slug));
	}

	@PutMapping("/{slug}")
	public ApiResponse<PageResponse> update(
			@PathVariable String slug,
			@RequestBody @Valid PageUpdateRequest request,
			HttpSession session) {
		authService.requireAdmin(session);
		return ApiResponse.ok(pageContentService.upsert(slug, request));
	}
}
