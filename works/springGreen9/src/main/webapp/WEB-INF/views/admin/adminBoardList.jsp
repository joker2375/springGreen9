<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 전체 게시글 관리</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    body { background-color: #f4f7f6; font-family: 'Noto Sans KR', sans-serif; }
    .admin-card { background: #fff; border-radius: 15px; border: none; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
    .table thead { background-color: #343a40; color: #fff; }
    .category-badge { width: 70px; font-size: 0.8rem; }
    .btn-delete { transition: all 0.2s; }
    .btn-delete:hover { background-color: #dc3545; color: #fff; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container">
  <div class="row mb-4 align-items-center">
    <div class="col-6">
      <h2 class="fw-bold"><i class="fa-solid fa-list-check me-2 text-primary"></i>전체 게시글 관리</h2>
    </div>
    <div class="col-6 text-end">
      <a href="${ctp}/admin/adminMain" class="btn btn-outline-secondary shadow-sm">
        <i class="fa-solid fa-gauge-high"></i> 대시보드 돌아가기
      </a>
    </div>
  </div>

  <div class="card admin-card p-4">
    <div class="table-responsive">
      <table class="table table-hover text-center align-middle m-0">
        <thead>
          <tr>
            <th style="width: 80px;">번호</th>
            <th style="width: 100px;">구분</th>
            <th>제목</th>
            <th style="width: 120px;">작성자</th>
            <th style="width: 150px;">작성일</th>
            <th style="width: 100px;">조회수</th>
            <th style="width: 100px;">관리</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="vo" items="${vos}">
            <tr>
              <td>${vo.idx}</td>
              <td>
                <c:choose>
                  <c:when test="${vo.category == '문의'}"><span class="badge bg-danger category-badge">문의</span></c:when>
                  <c:when test="${vo.category == '제안'}"><span class="badge bg-success category-badge">제안</span></c:when>
                  <c:otherwise><span class="badge bg-warning text-dark category-badge">후기</span></c:otherwise>
                </c:choose>
              </td>
              <td class="text-start">
                <a href="${ctp}/board/boardContent?idx=${vo.idx}" class="text-decoration-none text-dark fw-bold">
                  <c:if test="${vo.category == '문의'}"><i class="fa-solid fa-lock text-muted me-1"></i></c:if>
                  ${vo.title}
                </a>
              </td>
              <td><span class="badge bg-light text-dark border">${vo.mid}</span></td>
              <td><small class="text-muted">${fn:substring(vo.WDate, 0, 16)}</small></td>
              <td><span class="fw-bold">${vo.readNum}</span></td>
              <td>
                <button type="button" onclick="boardDelete(${vo.idx})" class="btn btn-sm btn-outline-danger btn-delete">
                  <i class="fa-solid fa-trash-can"></i>
                </button>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty vos}">
            <tr><td colspan="7" class="py-5 text-muted">등록된 게시글이 하나도 없습니다. 🦾</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  function boardDelete(idx) {
    if(!confirm(idx + "번 게시글을 정말 삭제하시겠습니까?")) return false;
    
    // 🚀 [수정] 주석을 해제하고 실제 컨트롤러 경로와 연결했어!
    location.href = "${ctp}/admin/boardDelete?idx=" + idx;
  }
</script>

</body>
</html>