package com.grace.church.domain;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PostRepository extends JpaRepository<PostEntity, Long> {
	Page<PostEntity> findByBoardTypeOrderByCreatedAtDesc(String boardType, Pageable pageable);

	Page<PostEntity> findByBoardTypeAndTitleContainingIgnoreCaseOrderByCreatedAtDesc(
			String boardType, String title, Pageable pageable);
}
