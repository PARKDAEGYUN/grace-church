package com.grace.church.service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.grace.church.domain.PageContentEntity;
import com.grace.church.domain.PageContentRepository;
import com.grace.church.global.GlobalExceptionHandler.BusinessException;
import com.grace.church.global.GlobalExceptionHandler.ErrorCode;
import com.grace.church.web.dto.PageDtos.PageListResponse;
import com.grace.church.web.dto.PageDtos.PageResponse;
import com.grace.church.web.dto.PageDtos.PageSummary;
import com.grace.church.web.dto.PageDtos.PageUpdateRequest;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PageContentService {

	public static final Map<String, String> PAGE_GROUPS = new LinkedHashMap<>();

	static {
		PAGE_GROUPS.put("intro", "교회소개");
		PAGE_GROUPS.put("intro-emeritus", "교회소개");
		PAGE_GROUPS.put("intro-pastor", "교회소개");
		PAGE_GROUPS.put("intro-history", "교회소개");
		PAGE_GROUPS.put("intro-staff", "교회소개");
		PAGE_GROUPS.put("intro-worship", "교회소개");
		PAGE_GROUPS.put("intro-facility", "교회소개");
		PAGE_GROUPS.put("intro-location", "교회소개");
		PAGE_GROUPS.put("nurture", "양육/훈련");
		PAGE_GROUPS.put("nurture-new", "양육/훈련");
		PAGE_GROUPS.put("nurture-disciple", "양육/훈련");
		PAGE_GROUPS.put("nurture-ministry", "양육/훈련");
		PAGE_GROUPS.put("nurture-panorama", "양육/훈련");
		PAGE_GROUPS.put("org", "기관소개");
		PAGE_GROUPS.put("org-men", "기관소개");
		PAGE_GROUPS.put("org-women", "기관소개");
		PAGE_GROUPS.put("org-soccer", "기관소개");
		PAGE_GROUPS.put("org-praise", "기관소개");
		PAGE_GROUPS.put("edu", "교육");
		PAGE_GROUPS.put("edu-kids", "교육");
		PAGE_GROUPS.put("edu-elementary", "교육");
		PAGE_GROUPS.put("edu-youth", "교육");
		PAGE_GROUPS.put("edu-young", "교육");
		PAGE_GROUPS.put("bulletin", "커뮤니티");
	}

	private final PageContentRepository pageContentRepository;

	@Transactional(readOnly = true)
	public PageResponse get(String slug) {
		PageContentEntity page = pageContentRepository.findById(slug)
				.orElseThrow(() -> new BusinessException(ErrorCode.PAGE_NOT_FOUND));
		return toResponse(page);
	}

	@Transactional(readOnly = true)
	public PageListResponse list() {
		List<PageSummary> pages = new ArrayList<>();
		for (Map.Entry<String, String> entry : PAGE_GROUPS.entrySet()) {
			String slug = entry.getKey();
			String group = entry.getValue();
			String title = pageContentRepository.findById(slug)
					.map(PageContentEntity::getTitle)
					.orElse(slug);
			pages.add(new PageSummary(slug, title, group));
		}
		return new PageListResponse(pages);
	}

	@Transactional
	public PageResponse upsert(String slug, PageUpdateRequest request) {
		if (!PAGE_GROUPS.containsKey(slug)) {
			throw new BusinessException(ErrorCode.PAGE_NOT_FOUND);
		}
		PageContentEntity page = pageContentRepository.findById(slug)
				.orElseGet(() -> new PageContentEntity(slug, request.title(), request.bodyHtml()));
		page.update(request.title().trim(), request.bodyHtml());
		return toResponse(pageContentRepository.save(page));
	}

	private PageResponse toResponse(PageContentEntity page) {
		return new PageResponse(page.getSlug(), page.getTitle(), page.getBodyHtml(), page.getUpdatedAt());
	}
}
