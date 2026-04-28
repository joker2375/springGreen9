<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor | ADMIN GIFT INPUT</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <style>
    /* 🦾 다크 모드 스타일 유지 */
    body { background-color: #040814 !important; color: #e0e6ed; font-family: 'Noto Sans KR', sans-serif; }
    
    /* 🦾 [수정] 가이드 문구(text-muted)를 밝은 흰색으로 강제 변경! */
    .text-muted { color: rgba(255, 255, 255, 0.8) !important; }
    
    .admin-card { background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 189, 3, 0.3); border-radius: 20px; padding: 40px; backdrop-filter: blur(10px); }
    
    /* 🦾 라벨(제목)은 강조색인 노란색 유지 */
    .form-label { color: #ffbd03; font-weight: bold; }
    
    /* 🦾 입력창 안의 글씨도 흰색으로 명확하게! */
    .form-control, .form-select { 
      background: rgba(255, 255, 255, 0.1); 
      border: 1px solid rgba(255, 255, 255, 0.2); 
      color: #fff !important; 
      border-radius: 10px; 
    }
    
    /* 🦾 placeholder(미리보기 글씨)도 잘 보이게 연한 흰색으로! */
    .form-control::placeholder { color: rgba(255, 255, 255, 0.5); }
    
    .form-control:focus, .form-select:focus { background: rgba(255, 255, 255, 0.15); border-color: #ffbd03; color: #fff; box-shadow: none; }
    .btn-submit { background: #ffbd03; color: #000; border: none; font-weight: bold; padding: 12px 30px; border-radius: 10px; transition: 0.3s; }
    .btn-submit:hover { background: #e6a900; transform: translateY(-3px); }
    
    /* 🦾 구분선 색상도 흰색 투명도로 조정 */
    .border-bottom { border-color: rgba(255, 255, 255, 0.15) !important; }
  </style>

  <script>
    'use strict';
    
    // 🦾 등록 전 유효성 검사
    function fCheck() {
      let productName = document.getElementById("productName").value;
      let price = document.getElementById("price").value;
      let fName = document.getElementById("fName").value;
      
      if(productName.trim() == "") {
        alert("상품명을 입력하세요! 🦾");
        return false;
      }
      if(price == "" || price <= 0) {
        alert("올바른 가격을 입력하세요! 🦾");
        return false;
      }
      
      document.adminForm.submit();
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container" style="min-height: 80vh; margin-top: 50px;">
  <div class="admin-card shadow-lg">
    <h2 class="fw-bold mb-4" style="color: #ffbd03;">
      <i class="fa-solid fa-gear me-2"></i>기프티콘 상품 등록
    </h2>
    <p class="text-muted mb-5 border-bottom pb-3">
      상점에 노출될 새로운 상품 정보를 입력해주세요. 🦾
    </p>
    
    <form name="adminForm" method="post" action="${ctp}/shop/giftInput" enctype="multipart/form-data">
      <div class="row">
        <div class="col-md-6 mb-4">
          <label for="category" class="form-label">카테고리</label>
          <select name="category" id="category" class="form-select">
            <option value="편의점">편의점</option>
            <option value="치킨">치킨</option>
            <option value="커피/음료">커피/음료</option>
            <option value="올리브영">올리브영</option>
            <option value="기타">기타</option>
          </select>
        </div>
        
        <div class="col-md-6 mb-4">
          <label for="productName" class="form-label">상품명</label>
          <input type="text" name="productName" id="productName" class="form-control" placeholder="예: 바나나우유" required />
        </div>
      </div>
      
      <div class="row">
        <div class="col-md-6 mb-4">
          <label for="price" class="form-label">필요 포인트 (P)</label>
          <input type="number" name="price" id="price" class="form-control" placeholder="숫자만 입력" required />
        </div>
        
        <div class="col-md-6 mb-4">
          <label for="fName" class="form-label">상품 이미지</label>
          <input type="file" name="fName" id="fName" class="form-control" accept="image/*" />
        </div>
      </div>
      
      <div class="mb-5">
        <label for="content" class="form-label">상품 상세 설명</label>
        <textarea name="content" id="content" rows="4" class="form-control" placeholder="상품에 대한 설명을 적어주세요. 🦾"></textarea>
      </div>
      
      <div class="text-center">
        <button type="button" class="btn-submit" onclick="fCheck()">
          <i class="fa-solid fa-plus me-2"></i>상품 등록하기
        </button>
        <button type="reset" class="btn btn-outline-secondary ms-2" style="border-radius: 10px; padding: 12px 30px; color: #fff;">
          다시 쓰기
        </button>
      </div>
    </form>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>