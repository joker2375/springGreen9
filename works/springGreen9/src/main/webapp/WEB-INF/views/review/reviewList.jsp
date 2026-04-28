<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>토닥이AI | 서비스 후기</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600;800&display=swap" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  
  <style>
    body { background-color: #f8f9fa; font-family: 'Pretendard', sans-serif;}
    .review-header {
      background: linear-gradient(135deg, #5d4037, #8d6e63);
      color: white;
      padding: 70px 0;
      border-radius: 0 0 60px 60px;
      margin-bottom: 60px;
      box-shadow: 0 15px 30px rgba(93,64,55,0.2);
    }
    .chart-container {
      background: white;
      border-radius: 30px;
      padding: 40px;
      margin-bottom: 60px;
      border: none;
      box-shadow: 0 15px 40px rgba(0,0,0,0.06);
    }
    .chart-title {
      font-size: 1.8rem;
      color: #4e342e;
      font-weight: 800;
      margin-bottom: 10px;
    }
    .review-card {
      background: #fff;
      border-radius: 25px;
      border: none;
      padding: 35px 30px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.05);
      transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
      position: relative;
      overflow: hidden;
      z-index: 1;
      height: 100%;
      display: flex;
      flex-direction: column;
    }
    .review-card::after {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 6px;
      background: linear-gradient(90deg, #ffca28, #ffb300);
      border-radius: 25px 25px 0 0;
    }
    .review-card::before {
      content: '\f10d';
      font-family: 'Font Awesome 6 Free';
      font-weight: 900;
      position: absolute;
      top: 25px;
      right: 30px;
      font-size: 5rem;
      color: rgba(93,64,55,0.03);
      z-index: -1;
      transform: rotate(-10deg);
    }
    .review-card:hover {
      transform: translateY(-12px);
      box-shadow: 0 20px 40px rgba(93,64,55,0.12);
    }
    .avatar-circle {
      width: 55px;
      height: 55px;
      border-radius: 50%;
      background: linear-gradient(135deg, #ffca28, #ff8f00);
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
      box-shadow: 0 5px 15px rgba(255,202,40,0.4);
      margin-right: 15px;
    }
    .star-color { color: #ffca28; font-size: 1.2rem; letter-spacing: 2px; margin-bottom: 15px;}
    .review-title { font-weight: 800; color: #3e2723; margin-top: 5px; margin-bottom: 15px; font-size: 1.35rem;}
    .review-content { color: #6d4c41; line-height: 1.7; font-size: 1rem; flex-grow: 1;}
    .btn-action { border-radius: 30px; font-weight: bold; padding: 12px 28px; transition: all 0.3s; }
    .btn-action:hover { transform: translateY(-3px); box-shadow: 0 8px 20px rgba(0,0,0,0.15); }
    .btn-review-write { background: linear-gradient(135deg, #ffca28, #ffb300); border: none; color: #3e2723; }
    .btn-review-write:hover { background: linear-gradient(135deg, #ffb300, #ffa000); color: #3e2723; }
    .author-name { font-size: 1.1rem; font-weight: 700; color: #4e342e; margin: 0; }
    .author-date { font-size: 0.85rem; color: #9e9e9e; }
  </style>
  <script>
    function loginCheck() {
      if(confirm("후기를 남기려면 로그인이 필요해! 🦾\n로그인 페이지로 이동할까?")) {
        location.href = "${ctp}/member/memberLogin";
      }
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="review-header text-center">
  <h1 class="fw-bold mb-3"><i class="fa-solid fa-star-half-stroke me-3"></i>토닥이AI 후기</h1>
  <p class="fs-5 text-white-50 m-0">토닥이와 함께한 소중한 시간들을 확인해보세요! 🦾</p>
</div>

<div class="container">
  
  <div class="row justify-content-center">
    <div class="col-lg-8 col-md-10 text-center chart-container">
      <h5 class="chart-title">전체 별점 분포도 📊</h5>
      <p class="text-muted mb-4">유저들의 솔직한 후기 데이터를 기반으로 실시간 집계됩니다.</p>
      <div style="max-width: 400px; margin: 0 auto; position: relative;">
        <canvas id="starChart"></canvas>
      </div>
    </div>
  </div>

  <div class="d-flex justify-content-between align-items-center mb-5">
    <button type="button" onclick="location.href='${ctp}/';" class="btn btn-outline-secondary btn-action px-4 bg-white">
      <i class="fa-solid fa-house me-2"></i>홈으로
    </button>
    
    <c:if test="${empty sessionScope.sMid}">
      <a href="javascript:loginCheck();" class="btn btn-review-write btn-action px-4 shadow-sm">
        <i class="fa-solid fa-pen-to-square me-2"></i>후기 남기기
      </a>
    </c:if>
    <c:if test="${not empty sessionScope.sMid}">
      <a href="${ctp}/review/reviewInput" class="btn btn-review-write btn-action px-4 shadow-sm">
        <i class="fa-solid fa-pen-to-square me-2"></i>후기 남기기
      </a>
    </c:if>
  </div>

  <div class="row g-4 mb-5">
    <c:forEach var="vo" items="${vos}">
      <div class="col-lg-4 col-md-6">
        <div class="review-card">
          <div class="d-flex align-items-center mb-4">
            <div class="avatar-circle">
              <i class="fa-solid fa-user-astronaut"></i>
            </div>
            <div>
              <p class="author-name">${vo.mid}</p>
              <span class="author-date">${fn:substring(vo.WDate, 0, 10)}</span>
            </div>
          </div>
          
          <div class="star-color">
            <c:forEach var="i" begin="1" end="${vo.star}">
              <i class="fa-solid fa-star"></i>
            </c:forEach>
            <c:forEach var="i" begin="1" end="${5 - vo.star}">
              <i class="fa-regular fa-star text-black-50" style="opacity: 0.3;"></i>
            </c:forEach>
            <span class="ms-2 text-muted fw-bold" style="font-size: 0.9rem;">${vo.star}.0</span>
          </div>

          <h5 class="review-title">${vo.title}</h5>
          <div class="review-content text-break">
            ${fn:replace(vo.content, cn, '<br/>')}
          </div>
        </div>
      </div>
    </c:forEach>
    
    <c:if test="${empty vos}">
      <div class="col-12 text-center py-5">
        <i class="fa-solid fa-comment-slash fa-4x text-black-50 mb-4" style="opacity: 0.2;"></i>
        <h4 class="fw-bold text-secondary">아직 작성된 후기가 없어요</h4>
        <p class="text-muted">첫 번째 주인공이 되어보세요! 🦾</p>
      </div>
    </c:if>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  document.addEventListener("DOMContentLoaded", function() {
    let s5 = 0, s4 = 0, s3 = 0, s2 = 0, s1 = 0;
    <c:forEach var="vo" items="${vos}">
      if(${vo.star} == 5) s5++;
      else if(${vo.star} == 4) s4++;
      else if(${vo.star} == 3) s3++;
      else if(${vo.star} == 2) s2++;
      else if(${vo.star} == 1) s1++;
    </c:forEach>

    const total = s5 + s4 + s3 + s2 + s1;
    if(total === 0) return; // 데이터 없으면 차트 생략 가능 혹은 빈 차트

    const ctx = document.getElementById('starChart').getContext('2d');
    new Chart(ctx, {
      type: 'doughnut',
      data: {
        labels: ['5점', '4점', '3점', '2점', '1점'],
        datasets: [{
          data: [s5, s4, s3, s2, s1],
          backgroundColor: ['#ffb300', '#ffca28', '#ffd54f', '#ffe082', '#ffecb3'],
          hoverOffset: 15,
          borderWidth: 2,
          borderColor: '#ffffff'
        }]
      },
      options: {
        cutout: '70%',
        animation: {
          animateScale: true,
          animateRotate: true
        },
        plugins: {
          legend: { 
            position: 'bottom',
            labels: {
              padding: 20,
              usePointStyle: true,
              pointStyle: 'circle',
              font: {
                size: 14,
                family: 'Pretendard, sans-serif',
                weight: '600'
              }
            }
          },
          tooltip: {
            backgroundColor: 'rgba(78, 52, 46, 0.9)',
            padding: 15,
            titleFont: { size: 14, family: 'Pretendard' },
            bodyFont: { size: 14, family: 'Pretendard' },
            cornerRadius: 10,
            callbacks: {
              label: function(item) {
                const val = item.raw;
                const pct = total > 0 ? Math.round((val / total) * 100) : 0;
                return ' ' + item.label + ' : ' + val + '건 (' + pct + '%)';
              }
            }
          }
        }
      }
    });
  });
</script>
</body>
</html>