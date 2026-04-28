<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor | GIFT SHOP</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <style>
    /* 🦾 배경 및 전체 폰트 설정 */
    body { background-color: #040814 !important; color: #e0e6ed; font-family: 'Noto Sans KR', sans-serif; }
    
    /* 🦾 상단 헤더 섹션 */
    .shop-header { background: linear-gradient(135deg, rgba(255, 189, 3, 0.1) 0%, rgba(0, 242, 254, 0.1) 100%); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 20px; padding: 40px; margin-bottom: 20px; text-align: center; backdrop-filter: blur(10px); position: relative; }
    
    .shop-header .text-muted, 
    .product-card .text-muted,
    .container .text-muted { 
        color: rgba(255, 255, 255, 0.8) !important; 
    }

    /* 🚀 카테고리 필터 탭 스타일 🌌 */
    .filter-tabs { display: flex; justify-content: center; gap: 10px; margin-bottom: 40px; flex-wrap: wrap; }
    .tab-btn { background: rgba(255, 255, 255, 0.05); color: #fff; border: 1px solid rgba(255, 255, 255, 0.1); padding: 10px 25px; border-radius: 50px; cursor: pointer; transition: 0.3s; font-weight: bold; }
    .tab-btn:hover { background: rgba(255, 189, 3, 0.2); border-color: #ffbd03; color: #ffbd03; }
    .tab-btn.active { background: #ffbd03; color: #000; border-color: #ffbd03; box-shadow: 0 0 15px rgba(255, 189, 3, 0.4); }

    /* 🦾 상품 카드 디자인 🌌 */
    .product-card { 
        background: rgba(255, 255, 255, 0.03); 
        border: 1px solid rgba(255, 255, 255, 0.08); 
        border-radius: 24px; 
        overflow: hidden; 
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); 
        height: 100%; 
        position: relative;
        display: flex;
        flex-direction: column;
    }
    
    .product-card:hover { 
        transform: translateY(-12px); 
        border-color: #ffbd03; 
        box-shadow: 0 15px 40px rgba(255, 189, 3, 0.15);
        background: rgba(255, 255, 255, 0.05);
    }
    
    .img-container { 
        height: 220px; 
        overflow: hidden; 
        background: #fff; 
        display: flex; 
        align-items: center; 
        justify-content: center;
        padding: 20px;
    }
    
    .img-container img { 
        max-width: 100%; 
        max-height: 100%; 
        object-fit: contain; 
        transition: 0.6s ease; 
    }
    
    .product-card:hover .img-container img { transform: scale(1.1) rotate(2deg); }
    
    .category-badge { 
        position: absolute; 
        top: 15px; 
        left: 15px; 
        background: rgba(0, 0, 0, 0.7); 
        color: #ffbd03; 
        padding: 6px 14px; 
        border-radius: 12px; 
        font-size: 0.7rem; 
        font-weight: bold;
        border: 1px solid rgba(255, 189, 3, 0.5); 
        z-index: 2; 
        backdrop-filter: blur(5px);
    }
    
    .price-tag { color: #ffbd03; font-size: 1.35rem; font-weight: 800; letter-spacing: -0.5px; }
    
    .btn-buy { 
        background: linear-gradient(90deg, #ffbd03, #ffd700); 
        color: #000; 
        border: none; 
        border-radius: 14px; 
        padding: 12px 20px; 
        font-weight: 900; 
        width: 100%; 
        transition: 0.3s;
        box-shadow: 0 4px 15px rgba(255, 189, 3, 0.2);
    }
    
    .btn-buy:hover { 
        background: #fff; 
        color: #000;
        transform: scale(1.03); 
        box-shadow: 0 6px 20px rgba(255, 255, 255, 0.2);
    }

    .btn-back { position: absolute; top: 20px; left: 30px; color: rgba(255, 255, 255, 0.5); text-decoration: none; transition: 0.3s; font-size: 0.9rem; }
    .btn-back:hover { color: #ffbd03; transform: translateX(-5px); }
    
    .card-body-custom {
        padding: 24px;
        display: flex;
        flex-direction: column;
        flex-grow: 1;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
  </style>

  <script>
    'use strict';
    
    // 🚀 카테고리 필터링 함수 🌌
    function filterCategory(category, btn) {
        const items = document.querySelectorAll('.gift-item');
        const buttons = document.querySelectorAll('.tab-btn');
        
        buttons.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');

        items.forEach(item => {
            if (category === 'all' || item.getAttribute('data-category') === category) {
                item.style.display = 'block';
                item.style.animation = 'fadeIn 0.5s ease forwards';
            } else {
                item.style.display = 'none';
            }
        });
    }

    function buyGift(idx, name, price) {
      let userPoint = ${vo.point != null ? vo.point : 0}; 
      let mid = "${sMid}";
      
      if(userPoint < price) {
        alert('보유 포인트가 부족합니다! 🦾\n더 많은 대화로 포인트를 모아보세요!');
        return;
      }
      
      if(confirm(' [' + name + '] 상품을 구매하시겠습니까?\n ' + price + 'P가 차감됩니다. 🦾')) {
        $.ajax({
          url: "${ctp}/shop/giftBuy",
          type: "post",
          data: {
            mid: mid,
            giftIdx: idx,
            price: price
          },
          success: function(res) {
            if(res == "1") {
              alert('구매 성공! 🦾\n보관함으로 기프티콘이 발송되었습니다.');
              location.reload(); 
            } else {
              alert('구매 실패... 😭\n포인트가 부족하거나 오류가 발생했습니다.');
            }
          },
          error: function() {
            alert("전송 오류! 서버 연결을 확인해줘 미니야! 🦾");
          }
        });
      }
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container mt-5 mb-5">
  
  <div class="shop-header">
    <a href="${ctp}/member/memberMain" class="btn-back">
      <i class="fa-solid fa-arrow-left-long me-2"></i>대기실
    </a>

    <h1 class="fw-bold mb-2">GIFT <span style="color: #ffbd03;">SHOP</span></h1>
    <p class="text-muted">AI와 나눈 소중한 대화, 현실의 혜택으로 바꾸세요 🦾</p>
    <div class="mt-4 d-inline-block p-3 px-4" style="background: rgba(255,255,255,0.05); border-radius: 50px; border: 1px dashed #ffbd03;">
       <span class="me-2 text-muted">나의 보유 포인트:</span>
       <span class="fs-4 fw-bold" style="color: #ffbd03;">
         <i class="fa-solid fa-coins me-1"></i>
         <fmt:formatNumber value="${vo.point}" pattern="#,###" /> P
       </span>
    </div>
  </div>

  <div class="filter-tabs">
    <button class="tab-btn active" onclick="filterCategory('all', this)">전체</button>
    <button class="tab-btn" onclick="filterCategory('상품권', this)">상품권</button>
    <button class="tab-btn" onclick="filterCategory('편의점', this)">편의점</button>
    <button class="tab-btn" onclick="filterCategory('카페', this)">카페</button>
  </div>

  <div class="row g-4" id="giftList">
    <c:forEach var="item" items="${shopVos}">
      <div class="col-md-3 gift-item" data-category="${item.category}">
        <div class="product-card">
          <span class="category-badge"><i class="fa-solid fa-tag me-1"></i>${item.category}</span>
          <div class="img-container">
            <%-- 🚀 [수정 완료] VO에 저장된 파일명을 정확히 images 폴더와 매칭했어! 🌌 --%>
            <img src="${ctp}/images/${item.productImage}" 
                 onerror="this.src='${ctp}/images/no-image.png'" alt="상품이미지">
          </div>
          <div class="card-body-custom">
            <h5 class="fw-bold mb-1 text-white">${item.productName}</h5>
            <p class="small text-muted mb-4" style="flex-grow: 1;">${item.content} 🦾</p>
            <div class="d-flex justify-content-between align-items-center mb-3">
              <span class="price-tag"><fmt:formatNumber value="${item.price}" pattern="#,###"/> P</span>
            </div>
            <button class="btn-buy" onclick="buyGift(${item.idx}, '${item.productName}', ${item.price})">구매하기</button>
          </div>
        </div>
      </div>
    </c:forEach>

    <c:if test="${empty shopVos}">
        <div class="col-12 text-center py-5">
            <i class="fa-solid fa-store-slash fs-1 mb-3 text-muted"></i>
            <p class="text-muted">현재 준비된 상품이 없습니다. 🦾<br>잠시만 기다려 주세요!</p>
        </div>
    </c:if>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>