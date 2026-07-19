package com.grace.church.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@ConfigurationProperties(prefix = "app.upload")
public class UploadProperties {
	private String dir = "./uploads";
}
