<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 제안 목록</title>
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
    .suggestion-item {
      background: #fff;
      border-radius: 20px;
      border: none;
      box-shadow: 0 5px 20px rgba(0,0,0,0.03);
      transition: all 0.3s ease;
      margin-bottom: 20px;
      padding: 25px 35px;
      display: flex;
      align-items: center;
      position: relative;
      overflow: hidden;
      text-decoration: none;
      color: inherit;
    }
    .suggestion-item::before {
      content: '';
      position: absolute;
      left: 0;
      top: 0;
      bottom: 0;
      width: 6px;
      background: #4caf50;
      border-radius: 20px 0 0 20px;
      opacity: 0;
      transition: all 0.3s ease;
    }
    .suggestion-item:hover {
      transform: translateY(-5px);
      box-shadow: 0 15px 35px rgba(46,125,50,0.1);
      color: inherit;
    }
    .suggestion-item:hover::before {
      opacity: 1;
    }
    .s-icon-box {
      width: 65px;
      height: 65px;
      border-radius: 50%;
      background: #e8f5e9;
      color: #2e7d32;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.8rem;
      margin-right: 25px;
      flex-shrink: 0;
      box-shadow: inset 0 0 10px rgba(46,125,50,0.1);
    }
    .s-content { flex-grow: 1; }
    .s-title {
      font-size: 1.3rem;
      font-weight: 700;
      color: #2c3e50;
      margin-bottom: 10px;
      display: block;
      transition: color 0.2s;
    }
    .suggestion-item:hover .s-title { color: #2e7d32; }
    .s-meta { font-size: 0.95rem; color: #888; display: flex; gap: 20px; align-items: center; }
    .s-meta i { margin-right: 6px; color: #a5d6a7; }
    .s-badge {
      background: #f1f8e9;
      color: #33691e;
      border: 1px solid #dcedc8;
      padding: 5px 15px;
      border-radius: 20px;
      font-weight: 600;
      font-size: 0.85rem;
      display: inline-flex;
      align-items: center;
    }
    .s-badge i { color: #7cb342; margin-right: 5px; }
    .s-stats {
      text-align: right;
      min-width: 80px;
      padding-left: 20px;
      border-left: 2px dashed #eee;
    }
    .s-stat-item {
      font-size: 1.5rem;
      font-weight: 800;
      color: #4caf50;
      display: flex;
      flex-direction: column;
      align-items: center;
      line-height: 1;
    }
    .s-stat-label { font-size: 0.8rem; color: #aaa; font-weight: 600; margin-top: 5px; letter-spacing: 1px;}
    .btn-action { border-radius: 30px; font-weight: bold; padding: 12px 25px; transition: all 0.3s; }
    .btn-action:hover { transform: translateY(-3px); box-shadow: 0 8px 20px rgba(0,0,0,0.15); }
    .empty-state { padding: 80px 20px; text-align: center; color: #999; }
    .empty-state i { color: #c8e6c9; margin-bottom: 20px; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="suggestion-header text-center">
  <h1 class="fw-bold mb-3"><i class="fa-solid fa-lightbulb me-3"></i>서비스 제안 목록</h1>
  <p class="fs-5 text-white-50 m-0">여러분의 반짝이는 아이디어로 서비스를 더 멋지게 만들어주세요! ✨</p>
</div>

<div class="container" style="max-width: 1000px;">
  
  <div class="d-flex justify-content-between align-items-center mb-5">
    <button type="button" onclick="location.href='${ctp}/';" class="btn btn-outline-secondary btn-action px-4 bg-white">
      <i class="fa-solid fa-house me-2"></i>홈으로
    </button>
    <a href="${ctp}/suggestion/suggestionInput" class="btn btn-success btn-action px-4 shadow-sm">
      <i class="fa-solid fa-pen-to-square me-2"></i>새 제안 작성하기
    </a>
  </div>

  <div class="suggestion-list">
    <c:forEach var="vo" items="${vos}">
      <a href="${ctp}/admin/suggestionView?s_no=${vo.s_no}" class="suggestion-item">
        <div class="s-icon-box">
          <i class="fa-solid fa-comment-dots"></i>
        </div>
        <div class="s-content">
          <div class="s-title">${vo.title}</div>
          <div class="s-meta">
            <span class="s-badge"><i class="fa-solid fa-user-pen"></i>${vo.writer}</span>
            <span><i class="fa-regular fa-calendar"></i>${fn:substring(vo.s_date, 0, 10)}</span>
          </div>
        </div>
        <div class="s-stats">
          <div class="s-stat-item">
            ${vo.readcount}
            <span class="s-stat-label">조회수</span>
          </div>
        </div>
      </a>
    </c:forEach>
    
    <c:if test="${empty vos}">
      <div class="suggestion-item d-block text-center empty-state">
        <i class="fa-solid fa-box-open fa-5x"></i>
        <h4 class="fw-bold mt-4 text-dark">아직 등록된 제안이 없습니다</h4>
        <p class="mb-0">첫 번째 멋진 아이디어를 남겨주세요!</p>
      </div>
    </c:if>
  </div>
</div>

<p><br/><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>