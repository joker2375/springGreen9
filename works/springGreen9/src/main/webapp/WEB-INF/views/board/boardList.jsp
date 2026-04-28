<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>고객 보호 및 지원 센터</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f4f5f7; font-family: 'Pretendard', sans-serif; }
    .board-header {
      background: linear-gradient(135deg, #111827, #1f2937); /* 진중하고 무거운 다크 슬레이트 */
      color: white;
      padding: 60px 0;
      border-bottom: 4px solid #dc2626; /* 신고/경고를 상징하는 레드 포인트 */
      margin-bottom: 40px;
    }
    .board-header h1 { letter-spacing: -1px; font-weight: 700; font-size: 2.2rem; }
    .board-card {
      background: #fff;
      border-radius: 8px;
      border: 1px solid #e5e7eb;
      box-shadow: 0 4px 6px rgba(0,0,0,0.05);
      padding: 30px;
      margin-bottom: 60px;
    }
    .table-custom { border-collapse: separate; border-spacing: 0; margin-top: 0; }
    .table-custom thead th { 
      border-bottom: 2px solid #374151; 
      color: #111827; 
      font-weight: 700; 
      padding: 15px; 
      font-size: 0.95rem;
    }
    .table-custom tbody tr { 
      background: #fff; 
      border-bottom: 1px solid #e5e7eb;
      transition: background-color 0.2s; 
    }
    .table-custom tbody tr:hover { background-color: #f9fafb; }
    .table-custom tbody td { border: none; border-bottom: 1px solid #e5e7eb; padding: 18px 15px; vertical-align: middle; }
    
    .category-badge { border-radius: 4px; padding: 5px 10px; font-weight: 600; font-size: 0.8rem; letter-spacing: -0.5px; }
    .badge-qna { background-color: #fee2e2; color: #991b1b; border: 1px solid #fecaca; } /* 신고/소명 강렬한 레드톤 */
    .badge-sug { background-color: #f3f4f6; color: #374151; border: 1px solid #e5e7eb; }
    .badge-rev { background-color: #fef3c7; color: #92400e; border: 1px solid #fde68a; }
    
    .title-link { font-size: 1.05rem; font-weight: 500; color: #111827; text-decoration: none; transition: color 0.2s; }
    .title-link:hover { color: #dc2626; text-decoration: underline; }
    
    .btn-write { 
      background-color: #111827;
      color: white; 
      border: none; 
      border-radius: 6px; 
      font-weight: 600; 
      padding: 10px 24px; 
      transition: background-color 0.2s; 
      font-size: 0.95rem; 
    }
    .btn-write:hover { background-color: #dc2626; color: white; }
    
    .icon-lock { color: #9ca3af; font-size: 0.85em; margin-right: 5px; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="board-header text-center">
  <h1 class="mb-2"><i class="fa-solid fa-shield-halved me-3" style="color: #ef4444;"></i>고객 보호 및 지원 센터</h1>
  <p class="fs-6 text-white m-0" style="opacity: 0.8;">불량 이용자 신고 및 이용제한 해제 소명을 위한 관리자 1:1 전용 창구입니다.</p>
</div>

<div class="container" style="max-width: 1000px;">
  
  <div class="d-flex justify-content-between align-items-center mb-3">
    <div class="text-danger fw-bold" style="font-size: 0.9rem;"><i class="fa-solid fa-circle-exclamation me-1"></i> 모든 신고 및 소명 내역은 관리자와 본인만 확인할 수 있습니다.</div>
    <button type="button" onclick="location.href='${ctp}/board/boardInput';" class="btn btn-write">
      <i class="fa-solid fa-pen me-2"></i>문의/신고 작성
    </button>
  </div>

  <div class="board-card">
    <div class="table-responsive">
      <table class="table table-custom text-center m-0">
        <thead>
          <tr>
            <th style="width: 8%">번호</th>
            <th style="width: 14%">분류</th>
            <th style="width: 45%" class="text-start ps-4">제목</th>
            <th style="width: 13%">작성자</th>
            <th style="width: 12%">작성일</th>
            <th style="width: 8%">상태</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="vo" items="${vos}">
            <tr>
              <td class="text-muted">${vo.idx}</td>
              <td>
                <c:if test="${vo.category == '문의'}"><span class="badge badge-qna category-badge">신고/소명</span></c:if>
                <c:if test="${vo.category == '제안'}"><span class="badge badge-sug category-badge">제안</span></c:if>
                <c:if test="${vo.category == '후기'}"><span class="badge badge-rev category-badge">후기</span></c:if>
              </td>
              <td class="text-start ps-4">
                <c:choose>
                  <c:when test="${vo.category == '문의'}">
                    <c:if test="${sLevel == 0 || sMid == vo.mid}">
                      <a href="${ctp}/board/boardContent?idx=${vo.idx}" class="title-link">
                        <i class="fa-solid fa-lock icon-lock"></i>${vo.title}
                      </a>
                    </c:if>
                    <c:if test="${sLevel != 0 && sMid != vo.mid}">
                      <span class="text-muted" style="font-weight:400;"><i class="fa-solid fa-lock icon-lock"></i>비공개 게시글입니다.</span>
                    </c:if>
                  </c:when>
                  <c:otherwise>
                    <a href="${ctp}/board/boardContent?idx=${vo.idx}" class="title-link">${vo.title}</a>
                  </c:otherwise>
                </c:choose>
              </td>
              <td><span class="text-dark" style="font-size:0.9rem;">${vo.mid}</span></td>
              <td class="text-muted" style="font-size:0.85rem;">${vo.WDate.substring(0,10)}</td>
              <td>
                <c:choose>
                  <c:when test="${!empty vo.ansContent}">
                    <span class="badge bg-secondary" style="font-size: 0.75rem;">답변완료</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-light text-dark border" style="font-size: 0.75rem;">접수됨</span>
                  </c:otherwise>
                </c:choose>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty vos}">
            <tr>
              <td colspan="6" class="py-5">
                <div class="text-center my-4">
                  <i class="fa-solid fa-file-shield fa-3x text-muted mb-3" style="opacity: 0.3;"></i>
                  <h6 class="text-secondary fw-normal">등록된 신고 및 문의 내역이 없습니다.</h6>
                </div>
              </td>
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