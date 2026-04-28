<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>상품 관리 | 관리자 센터</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 1000px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    
    .btn-action { background-color: #dc2626; border: none; color: #fff; font-weight: 700; padding: 10px 20px; border-radius: 8px; transition: all 0.3s; text-decoration: none; }
    .btn-action:hover { background-color: #b91c1c; color: #fff; }
    
    /* 사용자 요청 반영: 표 안의 글씨를 검은색으로 명확하게 보이도록 화이트 톤의 깔끔한 데이터 테이블 적용 */
    .table-container { background: #fff; border-radius: 10px; padding: 10px; margin-top: 20px; overflow: hidden; }
    .table { color: #000 !important; margin-bottom: 0; }
    .table thead { background: #f1f5f9 !important; color: #1e293b !important; font-weight: 800; }
    .table th { border-bottom: 2px solid #cbd5e1; }
    .table-hover tbody tr:hover { background: #f8fafc !important; }
    .table td, .table th { padding: 15px 10px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; background-color: transparent !important; }
    
    .product-img { width: 60px; height: 60px; object-fit: cover; border-radius: 8px; border: 1px solid #cbd5e1; }
    .badge-category { background: #fee2e2; color: #ef4444; border: 1px solid #fca5a5; font-weight: 700; padding: 5px 12px; border-radius: 20px; }
    
    .btn-delete { background: transparent; color: #ef4444; border: 1px solid #ef4444; border-radius: 6px; padding: 5px 12px; font-weight: 600; transition: 0.3s; }
    .btn-delete:hover { background: #ef4444; color: #fff; }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script>
    function deleteCheck(idx) {
      Swal.fire({
        title: '상품 삭제',
        text: "정말 이 상품을 스토어에서 내리시겠습니까?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#dc2626',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '삭제',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          location.href = "${ctp}/admin/adminShopDelete?idx=" + idx;
        }
      });
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<div class="container admin-content">
  <div class="admin-card">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="page-title m-0"><i class="fa-solid fa-list-check text-danger me-2"></i> 기프티콘 상품 관리</h3>
      <a href="${ctp}/admin/adminShopInput" class="btn-action"><i class="fa-solid fa-plus me-1"></i> 새 상품 추가</a>
    </div>
    
    <div class="table-container shadow">
      <div class="table-responsive">
        <table class="table table-hover text-center">
          <thead>
            <tr>
              <th>번호</th>
              <th>이미지</th>
              <th>카테고리</th>
              <th>상품명</th>
              <th>가격 (Point)</th>
              <th>관리</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="vo" items="${vos}" varStatus="st">
              <tr>
                <td class="fw-bold text-dark">${st.count}</td>
                <td>
                  <img src="${ctp}/images/${vo.productImage}" class="product-img" 
                       onerror="this.src='${ctp}/images/no-image.png'">
                </td>
                <td><span class="badge-category">${vo.category}</span></td>
                <td class="text-start fw-bold text-dark">${vo.productName}</td>
                <td class="fw-bold" style="color: #2563eb;"><fmt:formatNumber value="${vo.price}" pattern="#,###"/> P</td>
                <td>
                  <button class="btn-delete" onclick="deleteCheck(${vo.idx})"><i class="fa-solid fa-trash-can"></i> 삭제</button>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty vos}">
              <tr><td colspan="6" class="py-5 text-muted fw-bold">등록된 상품이 없습니다.</td></tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>