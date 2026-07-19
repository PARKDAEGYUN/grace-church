# 은혜교회 사이트 (Spring Boot WAS + MariaDB)

## 실행

```powershell
cd C:\Users\bigvi\Workspace\grace-church
docker compose up -d --build
```

## 접속

- http://localhost:8092/

## 계정

- 관리자: `admin` / `admin123`
- 회원가입 페이지에서 일반 회원 가입 가능

## 기능

- 로그인 / 로그아웃 / 회원가입 (세션)
- 게시판 글 등록·수정·삭제
- 이미지 업로드 (JPEG/PNG/GIF/WebP)
- 포토갤러리 사진 등록

## DB

- MariaDB `gracechurch` (호스트 포트 3308)
- 테이블: `members`, `posts`, `post_images`
