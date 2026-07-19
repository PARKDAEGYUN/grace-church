package com.grace.church.service;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.grace.church.domain.MemberEntity;
import com.grace.church.domain.MemberRepository;
import com.grace.church.global.GlobalExceptionHandler.BusinessException;
import com.grace.church.global.GlobalExceptionHandler.ErrorCode;
import com.grace.church.web.dto.AuthDtos.LoginRequest;
import com.grace.church.web.dto.AuthDtos.MemberResponse;
import com.grace.church.web.dto.AuthDtos.RegisterRequest;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AuthService {

	public static final String SESSION_MEMBER_ID = "MEMBER_ID";

	private final MemberRepository memberRepository;
	private final PasswordEncoder passwordEncoder;

	@Transactional
	public MemberResponse register(RegisterRequest request) {
		if (memberRepository.existsByUsername(request.username().trim())) {
			throw new BusinessException(ErrorCode.DUPLICATE_USERNAME);
		}
		MemberEntity member = memberRepository.save(new MemberEntity(
				request.username().trim(),
				passwordEncoder.encode(request.password()),
				request.displayName().trim(),
				"MEMBER"));
		return toResponse(member);
	}

	public MemberResponse login(LoginRequest request, HttpSession session) {
		MemberEntity member = memberRepository.findByUsername(request.username().trim())
				.orElseThrow(() -> new BusinessException(ErrorCode.LOGIN_FAILED));
		if (!passwordEncoder.matches(request.password(), member.getPasswordHash())) {
			throw new BusinessException(ErrorCode.LOGIN_FAILED);
		}
		session.setAttribute(SESSION_MEMBER_ID, member.getId());
		return toResponse(member);
	}

	public void logout(HttpSession session) {
		session.invalidate();
	}

	public MemberResponse me(HttpSession session) {
		Long memberId = currentMemberId(session);
		if (memberId == null) {
			return null;
		}
		return memberRepository.findById(memberId)
				.map(this::toResponse)
				.orElse(null);
	}

	public Long requireMemberId(HttpSession session) {
		Long memberId = currentMemberId(session);
		if (memberId == null) {
			throw new BusinessException(ErrorCode.UNAUTHORIZED);
		}
		return memberId;
	}

	public MemberEntity requireMember(HttpSession session) {
		return memberRepository.findById(requireMemberId(session))
				.orElseThrow(() -> new BusinessException(ErrorCode.UNAUTHORIZED));
	}

	public MemberEntity requireAdmin(HttpSession session) {
		MemberEntity member = requireMember(session);
		if (!member.isAdmin()) {
			throw new BusinessException(ErrorCode.FORBIDDEN);
		}
		return member;
	}

	public Long currentMemberId(HttpSession session) {
		Object value = session.getAttribute(SESSION_MEMBER_ID);
		return value instanceof Long id ? id : null;
	}

	private MemberResponse toResponse(MemberEntity member) {
		return new MemberResponse(member.getId(), member.getUsername(), member.getDisplayName(), member.getRole());
	}
}
