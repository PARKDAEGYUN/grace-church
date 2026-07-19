package com.grace.church.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.grace.church.config.UploadProperties;
import com.grace.church.global.GlobalExceptionHandler.BusinessException;
import com.grace.church.global.GlobalExceptionHandler.ErrorCode;

import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class ImageStorageService {

	private static final Map<String, String> ALLOWED_EXTENSIONS = Map.ofEntries(
			Map.entry("image/jpeg", ".jpg"),
			Map.entry("image/png", ".png"),
			Map.entry("image/gif", ".gif"),
			Map.entry("image/webp", ".webp"),
			Map.entry("video/mp4", ".mp4"),
			Map.entry("video/webm", ".webm"),
			Map.entry("video/quicktime", ".mov"));

	private final UploadProperties uploadProperties;

	@PostConstruct
	void init() throws IOException {
		Files.createDirectories(Path.of(uploadProperties.getDir()).resolve("posts").toAbsolutePath().normalize());
	}

	public String store(MultipartFile file) {
		if (file == null || file.isEmpty()) {
			throw new BusinessException(ErrorCode.INVALID_INPUT);
		}
		String contentType = file.getContentType();
		if (contentType == null || !ALLOWED_EXTENSIONS.containsKey(contentType)) {
			throw new BusinessException(ErrorCode.IMAGE_INVALID);
		}
		String filename = UUID.randomUUID() + ALLOWED_EXTENSIONS.get(contentType);
		Path target = Path.of(uploadProperties.getDir()).resolve("posts").resolve(filename).toAbsolutePath().normalize();
		try {
			file.transferTo(target);
		} catch (IOException ex) {
			throw new BusinessException(ErrorCode.IMAGE_UPLOAD_FAILED);
		}
		return "/uploads/posts/" + filename;
	}
}
