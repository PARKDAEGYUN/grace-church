package com.grace.church.domain;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface PostImageRepository extends JpaRepository<PostImageEntity, Long> {
	List<PostImageEntity> findByPostIdOrderBySortOrderAsc(Long postId);

	void deleteByPostId(Long postId);
}
