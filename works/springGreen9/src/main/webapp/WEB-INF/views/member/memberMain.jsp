<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- 🦾 JSTL 함수 사용을 위해 추가! --%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor | MY DASHBOARD</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <style>
    /* 🦾 기존 스타일 코드 100% 유지 */
    body { background-color: #040814 !important; color: #e0e6ed; font-family: 'Noto Sans KR', sans-serif; }
    .dashboard-card { background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(0, 242, 254, 0.2); border-radius: 20px; padding: 40px; margin-top: 30px; backdrop-filter: blur(10px); }
    .btn-action { background: rgba(0, 242, 254, 0.05); border: 1px solid #00f2fe; color: #00f2fe; padding: 30px; border-radius: 15px; text-align: center; text-decoration: none; display: block; transition: all 0.3s ease; height: 100%; }
    .btn-action:hover { background: #00f2fe; color: #000; transform: translateY(-5px); box-shadow: 0 0 20px rgba(0, 242, 254, 0.5); }
    .btn-action i { font-size: 3rem; margin-bottom: 15px; display: block; }
    .user-info-text { border-left: 4px solid #ff00cc; padding-left: 15px; }
    .point-widget { background: rgba(255, 189, 3, 0.1); border: 1px solid #ffbd03; padding: 15px 25px; border-radius: 15px; display: inline-block; }
    .btn-update-profile { font-size: 0.75rem; color: #888; border: 1px solid rgba(255,255,255,0.2); padding: 3px 12px; border-radius: 20px; text-decoration: none; transition: 0.3s; vertical-align: middle; }
    .btn-update-profile:hover { color: #fff; border-color: #fff; background: rgba(255,255,255,0.1); }
    
    /* 🦾 [추가] 가이드글 색상 강제 변경 */
    .user-info-text .guide-text { color: rgba(255, 255, 255, 0.8) !important; font-weight: 300; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container" style="min-height: 80vh;">
  <div class="dashboard-card">
    
    <div class="row align-items-center mb-4">
      <div class="col-md-7">
        <div class="user-info-text">
          <h2 class="fw-bold">
            <span style="color: #00f2fe;">${sNickName}</span>님, 반갑습니다! 🦾
            <a href="${ctp}/member/memberUpdate" class="btn-update-profile ms-2">
              <i class="fa-solid fa-user-gear me-1"></i>정보 수정
            </a>
          </h2>
          <p class="guide-text m-0">포인트 미션을 완료하고 보상을 받으세요.</p>
        </div>
      </div>
      <div class="col-md-5 text-md-end mt-3 mt-md-0">
        <div class="point-widget">
          <small class="text-muted d-block" style="font-size: 0.75rem; letter-spacing: 1px;">AVAILABLE POINTS</small>
          <span class="fs-3 fw-bold" style="color: #ffbd03;">
            <i class="fa-solid fa-coins me-2"></i>
            <fmt:formatNumber value="${vo.point}" pattern="#,###" /> 
            <span style="font-size: 1rem;">P</span>
          </span>
        </div>
      </div>
    </div>

    <%-- 🦾 [수정] row-cols 구성을 사용하여 4개의 버튼이 예쁘게 정렬되도록 함! 🌌 --%>
    <div class="row g-4 mb-5">
      <div class="col-6 col-md-3">
        <a href="${ctp}/ai/aiCreate" class="btn-action">
          <i class="fa-solid fa-wand-magic-sparkles"></i>
          <h4 class="fw-bold">AI 만들기</h4>
          <p class="small m-0">성격과 말투 설정 <br>AI 창조</p>
        </a>
      </div>
      <div class="col-6 col-md-3">
        <a href="${ctp}/ai/aiList" class="btn-action" style="border-color: #ff00cc; color: #ff00cc;">
          <i class="fa-solid fa-comments"></i>
          <h4 class="fw-bold">AI 채팅</h4>
          <p class="small m-0">창조한 AI들과 <br>실시간 대화</p>
        </a>
      </div>
      <div class="col-6 col-md-3">
        <a href="${ctp}/shop/giftShop" class="btn-action" style="border-color: #ffbd03; color: #ffbd03;">
          <i class="fa-solid fa-gift"></i>
          <h4 class="fw-bold">기프트샵</h4>
          <p class="small m-0">포인트로 <br>기프티콘 구매</p>
        </a>
      </div>
      <%-- 🌌 [신규 추가] 나의 기프트박스 버튼! 🦾 --%>
      <div class="col-6 col-md-3">
        <a href="${ctp}/member/myGiftBox" class="btn-action" style="border-color: #a855f7; color: #a855f7;">
          <i class="fa-solid fa-box-open"></i>
          <h4 class="fw-bold">기프트박스</h4>
          <p class="small m-0">내가 구매한 <br>상품 확인</p>
        </a>
      </div>
    </div>

    <div class="row">
      <div class="col-md-7 mb-4 mb-md-0">
        <div class="p-4 h-100" style="background: rgba(255,255,255,0.03); border-radius: 15px; border: 1px solid rgba(0, 242, 254, 0.1);">
          <h5 class="fw-bold mb-3" style="color: #00f2fe;">
            <i class="fa-solid fa-database me-2"></i>최근 활동 내역
          </h5>
          <div style="color: #ced4da; line-height: 1.6;">
            <c:if test="${chatCount > 0}">
                <p class="m-0">총 <b>${chatCount}회</b>의 AI 대화 기록이 시스템에 저장되었습니다.</p>
                <p class="small m-0" style="color: #00f2fe; opacity: 0.8;">활발한 활동 중입니다! 미션 완료까지 화이팅! 🦾</p>
            </c:if>
            <c:if test="${chatCount <= 0}">
                <p class="m-0">아직 생성된 AI나 대화 기록이 없습니다.</p>
                <p class="small m-0" style="color: #00f2fe; opacity: 0.8;">나만의 첫 번째 AI를 만들어 대화를 시작해보세요! 🦾</p>
            </c:if>
          </div>
        </div>
      </div>

      <div class="col-md-5">
        <div class="p-4 h-100" style="background: rgba(255, 255, 255, 0.02); border-radius: 15px; border: 1px solid rgba(255, 189, 3, 0.2);">
          <h5 class="fw-bold mb-3" style="color: #ffbd03;"><i class="fa-solid fa-bolt me-2"></i>Daily Mission</h5>
          
          <c:set var="displayCount" value="${chatCount % 10}" />
          <c:if test="${chatCount > 0 && displayCount == 0}"><c:set var="displayCount" value="10" /></c:if>
          
          <c:set var="progress" value="${(displayCount / 10) * 100}" />
          
          <div class="d-flex justify-content-between align-items-center mb-2">
            <span class="small" style="color: #ced4da;">AI와 대화 10회 하기</span>
            <span class="badge" style="background: #ffbd03; color: #000;">
                ${displayCount} / 10
            </span>
          </div>
          
          <div class="progress" style="height: 6px; background: rgba(255,255,255,0.1); border-radius: 10px;">
            <div class="progress-bar" style="width: ${progress}%; background: #ffbd03;"></div>
          </div>
          
          <p class="text-muted mt-3 small mb-0" style="opacity: 0.7;">
            <c:choose>
                <c:when test="${displayCount == 10}">
                    <span style="color: #ffbd03; font-weight: bold;">🎉 미션 완료! 100P 획득 (누적 ${chatCount}회)</span>
                </c:when>
                <c:otherwise>
                    * 10회 대화마다 100P가 지급됩니다.
                </c:otherwise>
            </c:choose>
          </p>
        </div>
      </div>
    </div> 
  </div> 
</div> 
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>