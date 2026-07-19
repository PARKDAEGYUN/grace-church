package com.grace.church.config;

import java.io.InputStream;
import java.util.Map;

import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.annotation.Order;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.grace.church.domain.PageContentEntity;
import com.grace.church.domain.PageContentRepository;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
@Order(100)
@RequiredArgsConstructor
public class PageContentBootstrap implements ApplicationRunner {

	private final PageContentRepository pageContentRepository;
	private final ObjectMapper objectMapper;

	@Override
	@Transactional
	public void run(ApplicationArguments args) {
		try {
			ClassPathResource resource = new ClassPathResource("page-seeds.json");
			if (!resource.exists()) {
				log.warn("page-seeds.json not found; skip page seed");
				return;
			}
			try (InputStream in = resource.getInputStream()) {
				Map<String, SeedPage> seeds = objectMapper.readValue(in, new TypeReference<>() {
				});
				int created = 0;
				for (Map.Entry<String, SeedPage> entry : seeds.entrySet()) {
					String slug = entry.getKey();
					if (!pageContentRepository.existsById(slug)) {
						SeedPage seed = entry.getValue();
						pageContentRepository.save(new PageContentEntity(slug, seed.title(), seed.bodyHtml()));
						created++;
					}
				}
				if (created > 0) {
					log.info("Seeded {} page contents", created);
				}
			}
		} catch (Exception ex) {
			log.error("Failed to seed page contents", ex);
		}
	}

	private record SeedPage(String title, String bodyHtml) {
	}
}
