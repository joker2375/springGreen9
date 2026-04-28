<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Admin | AI LOG MONITORING</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 1100px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    
    .btn-back { background: transparent; color: #9ca3af; border: 1px solid #4b5563; border-radius: 8px; font-weight: 600; padding: 10px 20px; transition: all 0.3s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
    .btn-back:hover { background: #374151; color: #fff; border-color: #6b7280; }
    
    .table { color: #d1d5db; border-color: #374151; margin-top: 10px; }
    .table thead { background: rgba(0,0,0,0.2); color: #9ca3af; font-weight: 700; border-bottom: 2px solid #4b5563; }
    .table-hover tbody tr:hover { background: rgba(255,255,255,0.03); color: #fff; }
    .table td, .table th { padding: 15px 10px; border-bottom: 1px solid #374151; vertical-align: middle; }
    
    .ai-thumb { width: 35px; height: 35px; border-radius: 50%; border: 1px solid #4b5563; object-fit: cover; }
    .badge-point { background: rgba(220, 38, 38, 0.1); color: #fca5a5; border: 1px solid rgba(220, 38, 38, 0.3); font-weight: 600; padding: 5px 12px; border-radius: 20px; }
    .badge-total { background: #dc2626; color: #fff; padding: 6px 15px; border-radius: 20px; font-weight: 600; }
    hr.admin-divider { border-top: 1px solid #374151; margin: 30px 0; opacity: 1; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<div class="container admin-content">
  <div class="admin-card">
    
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="page-title m-0">
        <i class="fa-solid fa-microchip text-danger me-2"></i> AI 감청 및 로그 분석기
      </h3>
      <a href="${ctp}/admin/adminMain" class="btn-back">
        <i class="fa-solid fa-arrow-left"></i> 대시보드
      </a>
    </div>

    <div class="d-flex justify-content-end mb-3">
      <span class="badge-total"><i class="fa-solid fa-database me-1"></i> 총 수집 로그: ${logVos.size()} 건</span>
    </div>

    <div class="table-responsive">
      <table class="table table-hover align-middle">
        <thead class="text-center">
          <tr>
            <th>번호</th>
            <th>타겟 유저 (ID)</th>
            <th>AI 상대</th>
            <th>대화 내용 (수집됨)</th>
            <th>발생 포인트</th>
            <th>수집 시각</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="vo" items="${logVos}">
            <tr>
              <td class="text-center text-secondary">${vo.idx}</td>
              <td class="fw-bold text-white"><i class="fa-solid fa-user-ninja me-2 text-secondary"></i>${vo.mid}</td>
              <td>
                <img src="${ctp}/resources/data/ai/images/${vo.aiImage}" class="ai-thumb me-2" onerror="this.src='${ctp}/resources/data/ai/images/noimage.png'">
                ${vo.aiName}
              </td>
              <td style="max-width: 400px;">
                <div class="text-truncate" title="${vo.content}" style="color: #9ca3af;">${vo.content}</div>
              </td>
              <td class="text-center">
                <span class="badge-point">+ ${vo.point} P</span>
              </td>
              <td class="text-center small text-secondary">
                ${vo.sendDate.substring(0, 16)}
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty logVos}">
            <tr>
              <td colspan="6" class="text-center py-5 text-secondary">수집된 대화 로그가 없습니다.</td>
            </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>