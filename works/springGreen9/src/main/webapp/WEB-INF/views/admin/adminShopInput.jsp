<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>상품 등록 | 관리자 센터</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 800px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    .btn-back { background: transparent; color: #9ca3af; border: 1px solid #4b5563; border-radius: 8px; font-weight: 600; padding: 10px 20px; transition: all 0.3s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
    .btn-back:hover { background: #374151; color: #fff; border-color: #6b7280; }
    
    .form-label { color: #d1d5db; font-weight: 700; margin-bottom: 8px; }
    .form-control, .form-select { background-color: #374151; border: 1px solid #4b5563; color: #fff; border-radius: 8px; padding: 12px 15px; }
    .form-control:focus, .form-select:focus { background-color: #4b5563; border-color: #dc2626; box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.2); color: #fff; outline: none; }
    .form-control::placeholder { color: #9ca3af; }
    
    .btn-save { background-color: #dc2626; border: none; color: #fff; font-weight: 700; padding: 12px 30px; border-radius: 8px; transition: all 0.3s; }
    .btn-save:hover { background-color: #b91c1c; }
    
    #imgPreview { max-width: 200px; margin-top: 15px; border-radius: 8px; display: none; border: 1px solid #4b5563; box-shadow: 0 4px 10px rgba(0,0,0,0.3); }
    hr.admin-divider { border-top: 1px solid #374151; margin: 30px 0; opacity: 1; }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script>
    'use strict';

    function fCheck() {
      let productName = document.getElementById("productName").value;
      let price = document.getElementById("price").value;
      let fName = document.getElementById("fName").value;
      let serverFile = document.getElementById("serverFile").value;

      if(productName.trim() == "" || price <= 0) {
        Swal.fire({icon: 'warning', title: '입력 오류', text: '상품명과 올바른 가격을 입력하세요!', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
        return false;
      }
      
      if(fName == "" && serverFile == "") {
        Swal.fire({icon: 'warning', title: '이미지 누락', text: '상품 이미지를 업로드하거나 서버에서 선택해 주세요!', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
        return false;
      }

      document.adminForm.submit();
    }

    function showPreview(e) {
      let img = document.getElementById("imgPreview");
      if(e.value != "") {
        img.src = "${ctp}/images/" + e.value;
        img.style.display = "block";
      } else {
        img.style.display = "none";
      }
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<div class="container admin-content">
  <div class="admin-card">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="page-title m-0"><i class="fa-solid fa-box-open text-danger me-2"></i> 신규 상품 등록</h3>
      <a href="javascript:history.back()" class="btn-back">
        <i class="fa-solid fa-arrow-left"></i> 뒤로가기
      </a>
    </div>
    
    <hr class="admin-divider" />
    
    <form name="adminForm" method="post" action="${ctp}/admin/adminShopInput" enctype="multipart/form-data">
      <div class="mb-4">
        <label class="form-label">카테고리</label>
        <select name="category" class="form-select">
          <option value="편의점">편의점</option>
          <option value="치킨/피자">치킨/피자</option>
          <option value="카페">카페</option>
          <option value="상품권">상품권</option>
          <option value="여행">여행</option>
          <option value="영화/기타">영화/기타</option>
        </select>
      </div>
      <div class="mb-4">
        <label class="form-label">상품명</label>
        <input type="text" name="productName" id="productName" class="form-control" placeholder="등록할 상품의 이름을 입력하세요">
      </div>
      <div class="mb-4">
        <label class="form-label">가격 (Point)</label>
        <input type="number" name="price" id="price" class="form-control" placeholder="차감될 포인트를 입력하세요">
      </div>
      
      <div class="mb-4">
        <label class="form-label text-danger">기존 이미지 선택 (서버 보관함)</label>
        <select name="serverFile" id="serverFile" class="form-select" onchange="showPreview(this)">
          <option value="">이미지를 고르지 않음 (새로 업로드 시)</option>
          <c:forEach var="file" items="${files}">
            <option value="${file}">${file}</option>
          </c:forEach>
        </select>
        <img id="imgPreview" src="" alt="미리보기" />
      </div>

      <div class="mb-4">
        <label class="form-label">직접 파일 업로드 (새로운 이미지일 때만)</label>
        <input type="file" name="fName" id="fName" class="form-control" accept="image/*">
      </div>
      <div class="mb-4">
        <label class="form-label">상세 설명</label>
        <textarea name="content" rows="4" class="form-control" placeholder="상품에 대한 상세 설명을 작성하세요"></textarea>
      </div>
      
      <hr class="admin-divider" />
      
      <div class="text-end">
        <button type="button" class="btn-save" onclick="fCheck()"><i class="fa-solid fa-check me-2"></i> 상품 등록 완료하기</button>
      </div>
    </form>
  </div>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>