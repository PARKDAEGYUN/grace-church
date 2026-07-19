package com.grace.church;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;

import com.grace.church.config.UploadProperties;

@SpringBootApplication
@EnableConfigurationProperties(UploadProperties.class)
public class GraceChurchApplication {

	public static void main(String[] args) {
		SpringApplication.run(GraceChurchApplication.class, args);
	}
}
