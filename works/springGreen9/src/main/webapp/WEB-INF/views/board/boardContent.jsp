<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<% pageContext.setAttribute("newLine", "\n"); %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>고객 보호 및 지원 센터 상세보기</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f4f5f7; font-family: 'Pretendard', sans-serif; }
    .board-header {
      background: linear-gradient(135deg, #111827, #1f2937);
      color: white;
      padding: 60px 0;
      border-bottom: 4px solid #dc2626;
      margin-bottom: 40px;
    }
    .content-card { 
      background: #fff; 
      border-radius: 8px; 
      border: 1px solid #e5e7eb; 
      box-shadow: 0 4px 6px rgba(0,0,0,0.05); 
      padding: 40px;
      margin-bottom: 40px;
    }
    .info-bar { 
      background: #f9fafb; 
      padding: 15px 20px; 
      border-radius: 6px; 
      margin-bottom: 30px; 
      font-size: 0.95rem; 
      color: #374151; 
      border: 1px solid #e5e7eb;
    }
    .badge-category { font-size: 0.85rem; padding: 6px 12px; border-radius: 4px; font-weight: 600; display: inline-block; margin-bottom: 15px; }
    .badge-qna { background-color: #fee2e2; color: #991b1b; border: 1px solid #fecaca; }
    .badge-sug { background-color: #f3f4f6; color: #374151; border: 1px solid #e5e7eb; }
    .badge-rev { background-color: #fef3c7; color: #92400e; border: 1px solid #fde68a; }
    
    .c-title { font-size: 1.8rem; font-weight: 700; color: #111827; margin-bottom: 25px; letter-spacing: -0.5px; }
    .content-body { min-height: 250px; line-height: 1.8; font-size: 1.05rem; color: #1f2937; }
    
    .admin-answer-section { 
      background-color: #f8fafc; 
      border-radius: 8px; 
      border-left: 4px solid #1d4ed8; 
      padding: 30px;
      margin-top: 40px;
    }
    
    .btn-action { border-radius: 6px; font-weight: 600; padding: 10px 24px; transition: background-color 0.2s; font-size: 0.95rem; }
    .btn-list { background: #fff; color: #374151; border: 1px solid #d1d5db; }
    .btn-list:hover { background: #f3f4f6; }
    .btn-admin { background: #111827; color: white; border: none; }
    .btn-admin:hover { background: #374151; }
    .btn-danger-custom { background: #fff; color: #dc2626; border: 1px solid #fca5a5; }
    .btn-danger-custom:hover { background: #fef2f2; border-color: #f87171; }
    
    .form-control:focus { border-color: #9ca3af; box-shadow: 0 0 0 0.2rem rgba(156,163,175,0.25); }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="board-header text-center">
  <h1 class="mb-2 fw-bold"><i class="fa-solid fa-file-contract me-3" style="color: #ef4444;"></i>신고 및 소명 내역 확인</h1>
  <p class="fs-6 text-white m-0" style="opacity: 0.8;">작성하신 내용과 관리자 답변을 확인합니다.</p>
</div>

<div class="container" style="max-width: 900px;">
  
  <div class="content-card">
    <div>
      <c:if test="${vo.category == '문의'}"><span class="badge badge-qna category-badge"><i class="fa-solid fa-triangle-exclamation me-1"></i>신고/소명</span></c:if>
      <c:if test="${vo.category == '제안'}"><span class="badge badge-sug category-badge">제안</span></c:if>
      <c:if test="${vo.category == '후기'}"><span class="badge badge-rev category-badge">후기</span></c:if>
      <h2 class="c-title"><i class="fa-solid fa-lock me-2 text-muted" style="font-size:0.8em;"></i>${vo.title}</h2>
    </div>

    <div class="info-bar d-flex justify-content-between align-items-center">
      <div>
        <span class="me-4"><i class="fa-solid fa-user me-2 text-secondary"></i><span class="fw-bold">${vo.mid}</span></span>
        <span><i class="fa-regular fa-calendar me-2 text-secondary"></i>${fn:substring(vo.WDate, 0, 16)}</span>
      </div>
      <div>
        <i class="fa-solid fa-shield me-1 text-danger"></i> 관리자 전용 열람
      </div>
    </div>

    <div class="content-body text-break">
      ${fn:replace(vo.content, newLine, "<br/>")}
    </div>
    
    <c:if test="${!empty vo.ansContent}">
      <div class="admin-answer-section">
        <h6 class="fw-bold mb-3" style="color: #1d4ed8;"><i class="fa-solid fa-gavel me-2"></i>관리자 답변 및 조치 내역</h6>
        <div style="line-height: 1.8; font-size: 1rem; color: #1f2937;">
          ${fn:replace(vo.ansContent, newLine, "<br/>")}
        </div>
      </div>
    </c:if>

    <div class="d-flex justify-content-between align-items-center mt-5 pt-4" style="border-top: 1px solid #e5e7eb;">
      <div>
        <c:if test="${sLevel == 0 || sMid == vo.mid}">
          <button type="button" onclick="boardDelete()" class="btn btn-danger-custom btn-action">내역 삭제</button>
        </c:if>
      </div>
      <div>
        <button type="button" onclick="location.href='${ctp}/board/boardList';" class="btn btn-list btn-action me-2">목록으로</button>
        <c:if test="${sLevel == 0}">
          <a href="${ctp}/admin/adminBoardList" class="btn btn-admin btn-action">전체 관리</a>
        </c:if>
      </div>
    </div>
  </div>

  <c:if test="${sLevel == 0}">
    <div class="content-card py-4">
      <h5 class="fw-bold mb-4" style="color: #111827;"><i class="fa-solid fa-pen-to-square me-2"></i>관리자 답변 등록 (처리 내역)</h5>
      <form name="adminAnswerForm" method="post" action="${ctp}/board/boardAnswerInput">
        <textarea name="ansContent" rows="5" class="form-control mb-3" style="background-color: #f9fafb;" placeholder="조치 결과 및 답변 내용을 상세히 기록하십시오.">${vo.ansContent}</textarea>
        <input type="hidden" name="idx" value="${vo.idx}"/>
        <div class="text-end">
          <button type="submit" class="btn btn-admin btn-action">답변 등록 및 수정</button>
        </div>
      </form>
    </div>
  </c:if>

</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  function boardDelete() {
    if(confirm("이 내역을 완전히 삭제하시겠습니까?\n삭제 후에는 복구가 불가능하며, 처리 이력이 남지 않을 수 있습니다.")) {
      location.href = "${ctp}/board/boardDelete?idx=${vo.idx}";
    }
  }
</script>
</body>
</html>