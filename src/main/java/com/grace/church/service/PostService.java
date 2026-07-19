package com.grace.church.service;

import java.util.List;
import java.util.Set;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.grace.church.domain.MemberEntity;
import com.grace.church.domain.MemberRepository;
import com.grace.church.domain.PostEntity;
import com.grace.church.domain.PostImageEntity;
import com.grace.church.domain.PostImageRepository;
import com.grace.church.domain.PostRepository;
import com.grace.church.global.GlobalExceptionHandler.BusinessException;
import com.grace.church.global.GlobalExceptionHandler.ErrorCode;
import com.grace.church.web.dto.PostDtos.PostDetailResponse;
import com.grace.church.web.dto.PostDtos.PostPageResponse;
import com.grace.church.web.dto.PostDtos.PostRequest;
import com.grace.church.web.dto.PostDtos.PostSummaryResponse;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PostService {

	private static final Set<String> ALLOWED_BOARDS = Set.of(
			"sermon", "event", "bible-write", "news", "share", "files", "edu",
			"gallery-church", "gallery-pastor", "gallery-edu", "gallery-new");

	private final PostRepository postRepository;
	private final PostImageRepository postImageRepository;
	private final MemberRepository memberRepository;

	@Transactional(readOnly = true)
	public PostPageResponse list(String boardType, String keyword, int page, int size) {
		validateBoard(boardType);
		PageRequest pageable = PageRequest.of(page, size);
		Page<PostEntity> result = (keyword == null || keyword.isBlank())
				? postRepository.findByBoardTypeOrderByCreatedAtDesc(boardType, pageable)
				: postRepository.findByBoardTypeAndTitleContainingIgnoreCaseOrderByCreatedAtDesc(
						boardType, keyword.trim(), pageable);

		List<PostSummaryResponse> posts = result.getContent().stream()
				.map(this::toSummary)
				.toList();
		return new PostPageResponse(posts, page, result.getTotalPages(), result.getTotalElements());
	}

	@Transactional
	public PostDetailResponse get(Long id) {
		PostEntity post = findPost(id);
		post.increaseViewCount();
		return toDetail(post);
	}

	@Transactional
	public PostDetailResponse create(String boardType, PostRequest request, Long authorId) {
		validateBoard(boardType);
		MemberEntity author = memberRepository.findById(authorId)
				.orElseThrow(() -> new BusinessException(ErrorCode.USER_NOT_FOUND));

		PostEntity post = postRepository.save(new PostEntity(
				boardType,
				request.title().trim(),
				request.content().trim(),
				author));
		saveImages(post.getId(), request.imageUrls());
		return toDetail(post);
	}

	@Transactional
	public PostDetailResponse update(Long id, PostRequest request, Long memberId, boolean admin) {
		PostEntity post = findPost(id);
		assertOwnerOrAdmin(post, memberId, admin);
		post.update(request.title().trim(), request.content().trim());
		postImageRepository.deleteByPostId(id);
		saveImages(id, request.imageUrls());
		return toDetail(post);
	}

	@Transactional
	public void delete(Long id, Long memberId, boolean admin) {
		PostEntity post = findPost(id);
		assertOwnerOrAdmin(post, memberId, admin);
		postImageRepository.deleteByPostId(id);
		postRepository.delete(post);
	}

	private void saveImages(Long postId, List<String> imageUrls) {
		if (imageUrls == null) {
			return;
		}
		int order = 0;
		for (String url : imageUrls) {
			if (url == null || url.isBlank()) {
				continue;
			}
			postImageRepository.save(new PostImageEntity(postId, url.trim(), order++));
		}
	}

	private void assertOwnerOrAdmin(PostEntity post, Long memberId, boolean admin) {
		if (!admin && !post.getAuthor().getId().equals(memberId)) {
			throw new BusinessException(ErrorCode.FORBIDDEN);
		}
	}

	private PostEntity findPost(Long id) {
		return postRepository.findById(id)
				.orElseThrow(() -> new BusinessException(ErrorCode.POST_NOT_FOUND));
	}

	private void validateBoard(String boardType) {
		if (!ALLOWED_BOARDS.contains(boardType)) {
			throw new BusinessException(ErrorCode.INVALID_INPUT);
		}
	}

	private PostSummaryResponse toSummary(PostEntity post) {
		List<String> images = postImageRepository.findByPostIdOrderBySortOrderAsc(post.getId()).stream()
				.map(PostImageEntity::getImageUrl)
				.toList();
		return new PostSummaryResponse(
				post.getId(),
				post.getBoardType(),
				post.getTitle(),
				post.getAuthor().getDisplayName(),
				post.getAuthor().getId(),
				post.getViewCount(),
				post.getCreatedAt(),
				images.isEmpty() ? null : images.get(0));
	}

	private PostDetailResponse toDetail(PostEntity post) {
		List<String> images = postImageRepository.findByPostIdOrderBySortOrderAsc(post.getId()).stream()
				.map(PostImageEntity::getImageUrl)
				.toList();
		return new PostDetailResponse(
				post.getId(),
				post.getBoardType(),
				post.getTitle(),
				post.getContent(),
				post.getAuthor().getDisplayName(),
				post.getAuthor().getId(),
				post.getViewCount(),
				images,
				post.getCreatedAt(),
				post.getUpdatedAt());
	}
}
