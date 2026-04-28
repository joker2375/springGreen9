<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>토닥이AI | 후기 남기기</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600;700;800&display=swap" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
      font-family: 'Pretendard', sans-serif;
    }
    .review-header {
      background: linear-gradient(135deg, #5d4037, #8d6e63);
      color: white;
      padding: 60px 0;
      border-radius: 0 0 50px 50px;
      margin-bottom: 50px;
      box-shadow: 0 10px 20px rgba(93,64,55,0.15);
    }
    .review-card {
      background: white;
      border-radius: 30px;
      box-shadow: 0 15px 40px rgba(0,0,0,0.06);
      padding: 50px;
      border: none;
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
    .btn-todak {
      background: linear-gradient(135deg, #ffca28, #ffb300);
      border: none;
      color: #4e342e;
    }
    .btn-todak:hover {
      background: linear-gradient(135deg, #ffb300, #ffa000);
      color: #4e342e;
    }
    .star-select {
      font-size: 1.1rem;
      color: #f57f17;
      font-weight: 600;
      background-color: #fffde7;
      border: 1px solid #fff59d;
    }
    .form-label {
      color: #4e342e;
      font-size: 1.1rem;
    }
    .form-control:focus, .form-select:focus {
      border-color: #ffca28;
      box-shadow: 0 0 0 0.25rem rgba(255, 202, 40, 0.25);
    }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="review-header text-center">
  <h1 class="fw-bold mb-3"><i class="fa-solid fa-pen-nib me-3"></i>후기 남기기</h1>
  <p class="fs-5 text-white-50 m-0">토닥이와 함께한 특별한 순간을 공유해주세요 🦾</p>
</div>

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8 review-card">
      <div class="text-center mb-5">
        <h2 class="fw-bold" style="color: #4e342e;">토닥이AI 생생 후기 작성</h2>
        <p class="text-muted mt-2">미니의 소중한 한마디가 토닥이에게 큰 힘이 돼요!</p>
      </div>

      <form name="reviewForm" method="post" action="${ctp}/review/reviewInput">
        <input type="hidden" name="category" value="후기" />
        
        <div class="mb-4">
          <label for="title" class="form-label fw-bold"><i class="fa-solid fa-heading me-2 text-warning"></i>제목</label>
          <input type="text" name="title" id="title" class="form-control form-control-lg bg-light" placeholder="기억에 남는 대화를 요약해주세요" required />
        </div>

        <div class="mb-4">
          <label for="star" class="form-label fw-bold"><i class="fa-solid fa-star me-2 text-warning"></i>토닥이 점수 (별점)</label>
          <select name="star" id="star" class="form-select form-select-lg star-select">
            <option value="5">★★★★★ (5점 - 최고예요!)</option>
            <option value="4">★★★★☆ (4점 - 좋았어요)</option>
            <option value="3">★★★☆☆ (3점 - 보통이에요)</option>
            <option value="2">★★☆☆☆ (2점 - 그냥 그래요)</option>
            <option value="1">★☆☆☆☆ (1점 - 아쉬워요)</option>
          </select>
        </div>

        <div class="mb-5">
          <label for="content" class="form-label fw-bold"><i class="fa-solid fa-comment-dots me-2 text-warning"></i>내용</label>
          <textarea name="content" id="content" rows="8" class="form-control bg-light" placeholder="토닥이와 대화하며 느낀 점을 자유롭게 적어주세요 🦾" required></textarea>
        </div>

        <div class="d-grid gap-3 d-md-flex justify-content-md-center mt-5">
          <button type="submit" class="btn btn-todak btn-action">후기 등록하기 🦾</button>
          <button type="button" class="btn btn-outline-secondary btn-action bg-white" onclick="location.href='${ctp}/review/reviewList';">돌아가기</button>
        </div>
      </form>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>