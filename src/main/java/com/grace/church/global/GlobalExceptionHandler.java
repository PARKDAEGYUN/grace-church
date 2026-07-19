package com.grace.church.global;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RestControllerAdvice
public class GlobalExceptionHandler {

	@ExceptionHandler(BusinessException.class)
	public ResponseEntity<ApiResponse<Void>> handleBusiness(BusinessException ex) {
		return ResponseEntity.status(ex.getErrorCode().getStatus())
				.body(ApiResponse.fail(ex.getErrorCode().getMessage()));
	}

	@ExceptionHandler(MethodArgumentNotValidException.class)
	public ResponseEntity<ApiResponse<Void>> handleValidation(MethodArgumentNotValidException ex) {
		String message = ex.getBindingResult().getFieldErrors().stream()
				.findFirst()
				.map(err -> err.getDefaultMessage() != null ? err.getDefaultMessage() : "잘못된 입력입니다.")
				.orElse("잘못된 입력입니다.");
		return ResponseEntity.badRequest().body(ApiResponse.fail(message));
	}

	@ExceptionHandler(Exception.class)
	public ResponseEntity<ApiResponse<Void>> handleOther(Exception ex) {
		return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
				.body(ApiResponse.fail(ex.getMessage() != null ? ex.getMessage() : "서버 오류가 발생했습니다."));
	}

	public record ApiResponse<T>(boolean success, T data, String message) {
		public static <T> ApiResponse<T> ok(T data) {
			return new ApiResponse<>(true, data, null);
		}

		public static <T> ApiResponse<T> fail(String message) {
			return new ApiResponse<>(false, null, message);
		}
	}

	@Getter
	@RequiredArgsConstructor
	public enum ErrorCode {
		INVALID_INPUT(HttpStatus.BAD_REQUEST, "잘못된 입력입니다."),
		UNAUTHORIZED(HttpStatus.UNAUTHORIZED, "로그인이 필요합니다."),
		FORBIDDEN(HttpStatus.FORBIDDEN, "권한이 없습니다."),
		USER_NOT_FOUND(HttpStatus.NOT_FOUND, "사용자를 찾을 수 없습니다."),
		DUPLICATE_USERNAME(HttpStatus.CONFLICT, "이미 사용 중인 아이디입니다."),
		LOGIN_FAILED(HttpStatus.UNAUTHORIZED, "아이디 또는 비밀번호가 올바르지 않습니다."),
		POST_NOT_FOUND(HttpStatus.NOT_FOUND, "게시글을 찾을 수 없습니다."),
		PAGE_NOT_FOUND(HttpStatus.NOT_FOUND, "페이지를 찾을 수 없습니다."),
		IMAGE_INVALID(HttpStatus.BAD_REQUEST, "지원하지 않는 파일 형식입니다. (이미지/동영상)"),
		IMAGE_UPLOAD_FAILED(HttpStatus.INTERNAL_SERVER_ERROR, "파일 업로드에 실패했습니다.");

		private final HttpStatus status;
		private final String message;
	}

	public static class BusinessException extends RuntimeException {
		@Getter
		private final ErrorCode errorCode;

		public BusinessException(ErrorCode errorCode) {
			super(errorCode.getMessage());
			this.errorCode = errorCode;
		}
	}
}
