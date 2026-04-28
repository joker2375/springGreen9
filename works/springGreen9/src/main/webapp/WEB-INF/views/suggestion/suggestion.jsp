<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<% pageContext.setAttribute("cn", "\n"); %>
<% pageContext.setAttribute("br", "<br/>"); %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>Sinterceptor.AI | 제안 내용 확인</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600;700;800&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; font-family: 'Pretendard', sans-serif; min-height: 100vh; }
    .suggestion-header {
      background: linear-gradient(135deg, #2e7d32, #4caf50);
      color: white;
      padding: 60px 0;
      border-radius: 0 0 50px 50px;
      margin-bottom: 50px;
      box-shadow: 0 10px 25px rgba(46,125,50,0.2);
    }
    .content-card { 
      background: #fff; 
      border-radius: 30px; 
      border: none; 
      box-shadow: 0 15px 40px rgba(0,0,0,0.05); 
      padding: 50px;
      margin-bottom: 60px;
    }
    .badge-label {
      background-color: #e8f5e9;
      color: #2e7d32;
      padding: 8px 20px;
      border-radius: 30px;
      font-weight: 700;
      font-size: 0.9rem;
      display: inline-block;
      margin-bottom: 20px;
    }
    .s-title {
      font-size: 2rem;
      font-weight: 800;
      color: #2c3e50;
      margin-bottom: 30px;
    }
    .info-bar { 
      background: #fafafa; 
      padding: 20px 30px; 
      border-radius: 15px; 
      margin-bottom: 40px; 
      font-size: 0.95rem; 
      color: #666; 
      border: 1px solid #eee;
    }
    .info-bar i { color: #81c784; margin-right: 8px; }
    .content-text { 
      min-height: 300px; 
      line-height: 1.8; 
      color: #444; 
      font-size: 1.1rem; 
    }
    .btn-action { 
      border-radius: 30px; 
      font-weight: bold; 
      padding: 15px 40px; 
      transition: all 0.3s; 
      font-size: 1.1rem;
    }
    .btn-action:hover { 
      transform: translateY(-3px); 
      box-shadow: 0 8px 20px rgba(0,0,0,0.15); 
    }
    .btn-list { background: linear-gradient(135deg, #2e7d32, #4caf50); border: none; color: white; }
    .btn-list:hover { background: linear-gradient(135deg, #1b5e20, #388e3c); color: white; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="suggestion-header text-center">
  <h1 class="fw-bold mb-3"><i class="fa-solid fa-lightbulb me-3"></i>제안 상세 내용</h1>
  <p class="fs-5 text-white-50 m-0">소중한 아이디어를 확인하고 있습니다 ✨</p>
</div>

<div class="container" style="max-width: 900px;">
  <div class="content-card">
    <div class="text-center">
      <span class="badge-label"><i class="fa-solid fa-check-circle me-2"></i>서비스 제안</span>
      <h2 class="s-title">${vo.title}</h2>
    </div>

    <div class="info-bar d-flex flex-wrap justify-content-between align-items-center">
      <div>
        <span class="me-4"><i class="fa-solid fa-user-circle"></i> <span class="text-dark fw-bold">${vo.writer}</span></span>
        <span><i class="fa-solid fa-clock"></i> ${fn:substring(vo.s_date, 0, 16)}</span>
      </div>
      <div>
        <i class="fa-solid fa-eye"></i> 조회수 <span class="fw-bold text-success">${vo.readcount}</span>
      </div>
    </div>

    <div class="content-text text-break">
      ${fn:replace(vo.content, cn, '<br/>')}
    </div>

    <hr style="border-color: #eee; margin: 50px 0;">

    <div class="text-center">
      <button type="button" onclick="location.href='${ctp}/suggestion/suggestionList';" class="btn btn-list btn-action">
        <i class="fa-solid fa-list me-2"></i>목록으로 돌아가기
      </button>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>