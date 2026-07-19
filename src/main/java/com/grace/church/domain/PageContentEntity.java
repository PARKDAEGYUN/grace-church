package com.grace.church.domain;

import java.time.Instant;

import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EntityListeners;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "page_contents")
@EntityListeners(AuditingEntityListener.class)
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class PageContentEntity {

	@Id
	@Column(length = 80)
	private String slug;

	@Column(nullable = false, length = 200)
	private String title;

	@Column(name = "body_html", nullable = false, columnDefinition = "LONGTEXT")
	private String bodyHtml;

	@LastModifiedDate
	@Column(name = "updated_at", nullable = false)
	private Instant updatedAt;

	public PageContentEntity(String slug, String title, String bodyHtml) {
		this.slug = slug;
		this.title = title;
		this.bodyHtml = bodyHtml;
	}

	public void update(String title, String bodyHtml) {
		this.title = title;
		this.bodyHtml = bodyHtml;
	}
}
