<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>나의 보관함 | Mini</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    /* 🦾 기존 스타일 유지 */
    body { background-color: #0f172a; color: #f1f5f9; font-family: 'Noto Sans KR', sans-serif; }
    .gift-card { background: rgba(30, 41, 59, 0.8); border: 1px solid #334155; border-radius: 15px; padding: 30px; margin-top: 20px; position: relative; }
    .item-card { background: #1e293b; border-radius: 12px; border: 1px solid #475569; transition: 0.3s; overflow: hidden; }
    .item-card:hover { transform: translateY(-7px); border-color: #38bdf8; box-shadow: 0 10px 20px rgba(56, 189, 248, 0.2); }
    .item-img { width: 100%; height: 160px; object-fit: cover; }
    .badge-status { background: #38bdf8; color: #0f172a; font-weight: bold; padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; }
    .buy-date { font-size: 0.85rem; color: #94a3b8; }
    .point-display { background: rgba(0, 242, 254, 0.1); border: 1px solid #00f2fe; padding: 10px 20px; border-radius: 12px; text-align: right; }

    /* 🦾 환불 버튼 스타일 유지 🌌 */
    .btn-refund { 
      background: transparent; 
      color: #ef4444; 
      border: 1px solid #ef4444; 
      font-size: 0.75rem; 
      padding: 2px 8px; 
      border-radius: 5px; 
      transition: 0.3s;
    }
    .btn-refund:hover { background: #ef4444; color: #fff; }

    /* 🚀 [추가] 돌아가기 버튼 스타일 (기프트샵과 통일!) 🌌 */
    .btn-back { color: rgba(255, 255, 255, 0.5); text-decoration: none; transition: 0.3s; font-size: 0.9rem; display: inline-block; margin-bottom: 15px; }
    .btn-back:hover { color: #00f2fe; transform: translateX(-5px); }
  </style>

  <script>
    'use strict';

    // 🚀 [환불 로직] Mapper에서 가져온 price를 그대로 넘겨줌! 🌌
    function refundGift(idx, price, productName) {
        if(!confirm("[" + productName + "] 상품을 환불하시겠습니까?\n" + price + "포인트가 반환됩니다. 🦾")) return;

        $.ajax({
            url: "${ctp}/shop/giftRefund",
            type: "post",
            data: {
                logIdx: idx,  
                price: price
            },
            success: function(res) {
                if(res == "1") {
                    alert("환불 처리가 완료되었습니다! 🌌");
                    location.reload();
                } else {
                    alert("환불 실패... 이미 사용했거나 오류가 발생했습니다. 😭");
                }
            },
            error: function() {
                alert("전송 오류! 서버 상태를 확인해줘 미니야! 🦾");
            }
        });
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container">
  <div class="gift-card shadow-lg">
    
    <a href="${ctp}/member/memberMain" class="btn-back">
      <i class="fa-solid fa-arrow-left-long me-2"></i>대기실로 돌아가기
    </a>

    <div class="d-flex justify-content-between align-items-center mb-4">
      <h2 class="fw-bold text-info m-0"><i class="fa-solid fa-box-open me-2"></i>나의 보관함</h2>
      <div class="point-display">
        <small class="text-secondary d-block" style="font-size: 0.7rem; letter-spacing: 1px; text-transform: uppercase;">Current Balance</small>
        <span class="fs-5 fw-bold" style="color: #00f2fe;">
          <i class="fa-solid fa-coins me-2"></i>
          <fmt:formatNumber value="${vo.point}" pattern="#,###" /> 
          <span style="font-size: 0.9rem;">P</span>
        </span>
      </div>
    </div>
    <hr class="border-secondary mb-4">

    <div class="row">
      <c:forEach var="item" items="${vos}">
        <div class="col-6 col-md-4 col-lg-3 mb-4">
          <div class="item-card h-100 shadow-sm">
            <img src="${ctp}/images/${item.productImage}" class="item-img" onerror="this.src='${ctp}/images/no-image.png'">
            <div class="p-3">
              <div class="d-flex justify-content-between align-items-center mb-2">
                <span class="badge-status">사용가능</span>
                <%-- 🦾 Mapper에서 가져온 price를 파라미터로 정확하게 전달! 🌌 --%>
                <button type="button" class="btn-refund" onclick="refundGift('${item.idx}', '${item.price}', '${item.productName}')">환불</button>
              </div>
              <h5 class="fw-bold text-white mb-1 text-truncate">${item.productName}</h5>
              <p class="text-secondary small mb-3">${item.category}</p>
              
              <div class="buy-date text-start small mb-1">
                <i class="fa-regular fa-calendar me-1"></i>구매: ${item.buyDate.substring(0,10)}
              </div>
              <div class="buy-date text-start small" style="color: #38bdf8; font-weight: bold;">
                <i class="fa-solid fa-hourglass-half me-1"></i>기한: ${item.expDate}
              </div>
              <%-- 🌌 환불 금액을 미리 확인할 수 있게 가격도 작게 표시해주면 좋겠지? ㅋㅋㅋ --%>
              <div class="text-end mt-2" style="font-size: 0.75rem; color: rgba(255,189,3,0.7);">
                <fmt:formatNumber value="${item.price}" pattern="#,###"/> P
              </div>
            </div>
          </div>
        </div>
      </c:forEach>

      <c:if test="${empty vos}">
        <div class="col-12 text-center py-5">
          <h4 class="text-secondary mb-3">보관함이 비어있어요!</h4>
          <p class="text-muted">상점에서 쇼핑해보세요!</p>
          <a href="${ctp}/shop/giftShop" class="btn btn-info mt-3 px-4 py-2 fw-bold">기프티콘 쇼핑하러 가기</a>
        </div>
      </c:if>
    </div>
  </div>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>