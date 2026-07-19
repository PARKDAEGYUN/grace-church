package com.grace.church.web;

import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.grace.church.domain.MemberEntity;
import com.grace.church.global.GlobalExceptionHandler.ApiResponse;
import com.grace.church.service.AuthService;
import com.grace.church.service.ImageStorageService;
import com.grace.church.service.PostService;
import com.grace.church.web.dto.PostDtos.ImageUploadResponse;
import com.grace.church.web.dto.PostDtos.PostDetailResponse;
import com.grace.church.web.dto.PostDtos.PostPageResponse;
import com.grace.church.web.dto.PostDtos.PostRequest;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
public class PostController {

	private final PostService postService;
	private final AuthService authService;
	private final ImageStorageService imageStorageService;

	@GetMapping("/boards/{boardType}/posts")
	public ApiResponse<PostPageResponse> list(
			@PathVariable String boardType,
			@RequestParam(required = false) String q,
			@RequestParam(defaultValue = "0") int page,
			@RequestParam(defaultValue = "20") int size) {
		return ApiResponse.ok(postService.list(boardType, q, page, size));
	}

	@GetMapping("/boards/{boardType}/posts/{id}")
	public ApiResponse<PostDetailResponse> get(@PathVariable String boardType, @PathVariable Long id) {
		return ApiResponse.ok(postService.get(id));
	}

	@PostMapping("/boards/{boardType}/posts")
	public ApiResponse<PostDetailResponse> create(
			@PathVariable String boardType,
			@RequestBody @Valid PostRequest request,
			HttpSession session) {
		Long memberId = authService.requireMemberId(session);
		return ApiResponse.ok(postService.create(boardType, request, memberId));
	}

	@PutMapping("/boards/{boardType}/posts/{id}")
	public ApiResponse<PostDetailResponse> update(
			@PathVariable String boardType,
			@PathVariable Long id,
			@RequestBody @Valid PostRequest request,
			HttpSession session) {
		MemberEntity member = authService.requireMember(session);
		return ApiResponse.ok(postService.update(id, request, member.getId(), member.isAdmin()));
	}

	@DeleteMapping("/boards/{boardType}/posts/{id}")
	public ApiResponse<Void> delete(
			@PathVariable String boardType,
			@PathVariable Long id,
			HttpSession session) {
		MemberEntity member = authService.requireMember(session);
		postService.delete(id, member.getId(), member.isAdmin());
		return ApiResponse.ok(null);
	}

	@PostMapping("/uploads/media")
	public ApiResponse<ImageUploadResponse> uploadMedia(@RequestParam("file") MultipartFile file, HttpSession session) {
		authService.requireMemberId(session);
		return ApiResponse.ok(new ImageUploadResponse(imageStorageService.store(file)));
	}

	@PostMapping("/uploads/images")
	public ApiResponse<ImageUploadResponse> upload(@RequestParam("file") MultipartFile file, HttpSession session) {
		return uploadMedia(file, session);
	}
}
