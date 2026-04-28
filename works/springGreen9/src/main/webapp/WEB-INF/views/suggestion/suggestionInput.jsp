<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 새 제안 작성</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600;700;800&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; font-family: 'Pretendard', sans-serif; }
    .suggestion-header {
      background: linear-gradient(135deg, #2e7d32, #4caf50);
      color: white;
      padding: 60px 0;
      border-radius: 0 0 50px 50px;
      margin-bottom: 50px;
      box-shadow: 0 10px 25px rgba(46,125,50,0.2);
    }
    .input-card {
      background: #fff;
      border-radius: 30px;
      border: none;
      padding: 50px;
      box-shadow: 0 15px 40px rgba(0,0,0,0.05);
      margin-bottom: 60px;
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
    .btn-submit { background: linear-gradient(135deg, #2e7d32, #4caf50); border: none; color: white; }
    .btn-submit:hover { background: linear-gradient(135deg, #1b5e20, #388e3c); color: white; }
    .form-label { color: #2e7d32; font-size: 1.1rem; }
    .form-control:focus {
      border-color: #4caf50;
      box-shadow: 0 0 0 0.25rem rgba(76, 175, 80, 0.25);
    }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="suggestion-header text-center">
  <h1 class="fw-bold mb-3"><i class="fa-solid fa-lightbulb me-3"></i>새 제안 작성</h1>
  <p class="fs-5 text-white-50 m-0">여러분의 반짝이는 아이디어로 서비스를 더 멋지게 만들어주세요! ✨</p>
</div>

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8 input-card">
      <div class="text-center mb-5">
        <h2 class="fw-bold" style="color: #2e7d32;">새로운 제안 남기기</h2>
        <p class="text-muted mt-2">소중한 의견을 상세히 적어주시면 서비스 발전에 큰 도움이 됩니다.</p>
      </div>

      <form name="suggestionForm" method="post" action="${ctp}/suggestion/suggestionInput">
        <div class="mb-4">
          <label for="title" class="form-label fw-bold"><i class="fa-solid fa-heading me-2"></i>제안 제목</label>
          <input type="text" name="title" id="title" class="form-control form-control-lg bg-light" placeholder="어떤 제안을 하고 싶으신가요?" required />
        </div>

        <div class="mb-5">
          <label for="content" class="form-label fw-bold"><i class="fa-solid fa-align-left me-2"></i>제안 내용</label>
          <textarea name="content" id="content" rows="8" class="form-control bg-light" placeholder="상세한 내용을 자유롭게 적어주세요. ✨" required></textarea>
        </div>

        <div class="d-grid gap-3 d-md-flex justify-content-md-center mt-5">
          <button type="submit" class="btn btn-submit btn-action">제안 등록하기 ✨</button>
          <button type="button" class="btn btn-outline-secondary btn-action bg-white" onclick="location.href='${ctp}/suggestion/suggestionList';">돌아가기</button>
        </div>
      </form>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>
