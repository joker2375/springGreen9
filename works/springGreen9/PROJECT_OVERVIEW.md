# 토닥이AI 프로젝트 개요

## 기술 스택
- **Backend**: Spring MVC (Java), MyBatis
- **Frontend**: JSP, Bootstrap 5, jQuery
- **AI**: Google Gemini API
- **DB**: MySQL (추정)

---

## 핵심 도메인 구조

| 패키지 | 역할 |
|---|---|
| `controller` | AdminController, AiController, BoardController, MemberController, ShopController, SuggestionController |
| `service` | 각 도메인별 Service + Impl |
| `dao` | MyBatis 기반 DAO |
| `vo` | AiVO, AiChatVO, GiftVO, MemberVO, BoardVO, SysLogVO, AiLogVO |
| `common` | BadWordFilterCommon (비속어 필터) |

---

## 현재 구현된 기능 전체 목록

### AI 기능 (핵심)
- [x] AI 캐릭터 생성 (이름 / 페르소나 / 배경스토리 / 이미지 선택)
- [x] AI와 채팅 (Gemini API 연동)
- [x] **대화 문맥 기억** — 최근 대화 5개를 프롬프트에 포함해 전송
- [x] AI 삭제
- [x] **AI 호감도(Affinity) 시스템** — AiVO.affinity 필드 존재
- [x] **선물하기** — 포인트 차감 후 AI 호감도 증가 (aiGiftBuy)
- [x] **AI 공개 공유소** — isPublic 토글 + publicAiList 페이지
- [x] AI 별점(star) 필드 존재

### 회원 시스템
- [x] 회원가입 / 로그인 / 정보수정
- [x] 레벨 시스템 (level 필드)
- [x] 포인트 시스템 (채팅 등으로 포인트 적립/차감)
- [x] 방문/대화 카운트 (visitCnt, talkCnt)
- [x] **비속어 경고 시스템** — 3회 누적 시 Level 99 자동 정지
- [x] 로그인 인터셉터 (LoginInterceptor)

### 기프트샵
- [x] 상품 목록 조회 (카테고리별)
- [x] 포인트로 상품 구매
- [x] 구매 내역 / 유효기간 (1년) 표시 (myGiftBox)

### 게시판
- [x] 일반 게시판 (boardList / boardContent / boardInput)
- [x] 건의 게시판 (SuggestionController)
- [x] 후기 게시판 (ReviewController, reviewList)
- [x] 1:1 문의 (최근 문의 관리자 대시보드 노출)

### 관리자
- [x] 회원 목록 조회 / 정보 수정 (memberUpdate)
- [x] 상품 등록 / 목록 관리
- [x] 게시판 목록 관리
- [x] AI 로그 (aiLog)
- [x] 시스템 로그 (systemLog) — 모든 주요 액션 자동 기록

### 공통
- [x] 비속어 필터 (BadWordFilterCommon — 하드코딩)
- [x] 시스템 로그 자동 기록 (AdminService.insertSysLog)
- [x] Bootstrap 5 네비게이션 / 푸터 공통 include

---

## 미구현 / 추가 예정 기능 → 아래 추천 목록 참고
