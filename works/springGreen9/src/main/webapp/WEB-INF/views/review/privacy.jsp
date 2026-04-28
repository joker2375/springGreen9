<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>개인정보처리방침 | 토닥이AI</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    body { background-color: #f8f9fa; }
    .privacy-header {
      background: #5D4037;
      color: white;
      padding: 60px 0;
      margin-bottom: 40px;
    }
    .privacy-card {
      background: white;
      border-radius: 20px;
      padding: 40px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.05);
    }
    .privacy-content {
      height: 500px;
      overflow-y: auto;
      padding: 20px;
      border: 1px solid #eee;
      border-radius: 10px;
      background-color: #fafafa;
      line-height: 1.8;
      font-size: 0.95rem;
      color: #444;
    }
    h4 { color: #5D4037; font-weight: bold; margin-top: 30px; margin-bottom: 15px; border-left: 4px solid #8D6E63; padding-left: 10px; }
    .privacy-content p { margin-bottom: 10px; }
    /* 스크롤바 커스텀 */
    .privacy-content::-webkit-scrollbar { width: 8px; }
    .privacy-content::-webkit-scrollbar-thumb { background: #8D6E63; border-radius: 10px; }
    .privacy-content::-webkit-scrollbar-track { background: #f1f1f1; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="privacy-header text-center">
  <h1 class="fw-bold">개인정보처리방침</h1>
  <p class="mb-0">토닥이AI는 이용자의 소중한 개인정보를 안전하게 보호합니다.</p>
</div>

<div class="container mb-5">
  <div class="privacy-card">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="fw-bold m-0">서비스 이용 약관</h3>
      <span class="badge bg-secondary">시행일자: 2026. 04. 16</span>
    </div>
    
    <div class="privacy-content">
      <p>본 방침은 '토닥이AI'(이하 '회사')가 제공하는 서비스 이용과 관련하여 회사가 이용자의 개인정보를 어떻게 수집, 이용, 보관 및 파기하는지에 대한 내용을 담고 있습니다.</p>

      <h4>제 1 조 (처리하는 개인정보의 항목)</h4>
      <p>회사는 서비스 제공을 위해 아래와 같은 최소한의 개인정보를 처리하고 있습니다.</p>
      <ul>
        <li>회원가입 시: 아이디, 비밀번호, 성명, 닉네임, 이메일 주소</li>
        <li>서비스 이용 과정: 접속 로그, IP 정보, 쿠키, 서비스 이용 기록</li>
      </ul>

      <h4>제 2 조 (개인정보의 처리 목적)</h4>
      <p>회사는 다음의 목적을 위해서만 개인정보를 처리합니다.</p>
      <p>1. 홈페이지 회원 가입 및 관리: 본인 식별, 부정 이용 방지, 각종 고지 사항 전달</p>
      <p>2. 서비스 제공: AI 콘텐츠 생성 및 맞춤형 결과 제공, 게시판 서비스 제공</p>
      <p>3. 고객 서비스: 민원 처리, 기술 지원 및 사용자 피드백 대응</p>

      <h4>제 3 조 (개인정보의 보유 및 이용기간)</h4>
      <p>회사는 이용자의 개인정보를 회원 탈퇴 시까지 보유하며, 목적 달성 시 지체 없이 파기합니다.</p>
      <p>단, 관계 법령에 따라 보존할 필요가 있는 경우 해당 기간 동안 보관합니다.</p>
      <ul>
        <li>웹사이트 방문 기록: 3개월 (통신비밀보호법)</li>
        <li>게시판 이용 기록: 6개월 이상</li>
      </ul>

      <h4>제 4 조 (개인정보 보호책임자)</h4>
      <p>이용자의 개인정보를 보호하고 관련 불만을 처리하기 위하여 아래와 같이 보호책임자를 지정하고 있습니다.</p>
      <p>- 책임자: 조경민 (Mini)</p>
      <p>- 이메일: support@todak-ai.com</p>
      <p>- 문의: 홈페이지 내 1:1 문의 게시판</p>

      <h4>제 5 조 (권익침해 구제방법)</h4>
      <p>정보주체는 아래의 기관에 대해 개인정보 침해에 대한 피해구제, 상담 등을 문의하실 수 있습니다.</p>
      <ul>
        <li>개인정보 침해신고센터 (privacy.kisa.or.kr / 국번없이 118)</li>
        <li>대검찰청 사이버수사과 (www.spo.go.kr / 국번없이 1301)</li>
      </ul>
      
      <p class="mt-5 text-center text-muted">본 방침은 2026년 4월 16일부터 시행됩니다.</p>
    </div>

    <div class="text-center mt-5">
      <button type="button" class="btn btn-outline-secondary px-5" onclick="history.back()">
        <i class="fa-solid fa-arrow-left me-2"></i> 이전으로 돌아가기
      </button>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>