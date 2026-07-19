package com.grace.church.config;

import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import com.grace.church.domain.MemberEntity;
import com.grace.church.domain.MemberRepository;

import lombok.RequiredArgsConstructor;

@Component
@RequiredArgsConstructor
public class AdminBootstrap implements ApplicationRunner {

	private final MemberRepository memberRepository;
	private final PasswordEncoder passwordEncoder;

	@Override
	public void run(ApplicationArguments args) {
		if (!memberRepository.existsByUsername("admin")) {
			memberRepository.save(new MemberEntity(
					"admin",
					passwordEncoder.encode("admin123"),
					"관리자",
					"ADMIN"));
		}
	}
}
