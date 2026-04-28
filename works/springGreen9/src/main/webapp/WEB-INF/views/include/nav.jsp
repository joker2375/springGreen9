<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>

<%-- 🦾 미니의 기존 투명 디자인 100% 유지! --%>
<nav class="navbar navbar-expand-sm navbar-dark sticky-top" style="background: rgba(0, 0, 0, 0.2) !important; backdrop-filter: blur(10px); border-bottom: 1px solid rgba(255,255,255,0.1) !important;">
  <div class="container-fluid">
    <%-- 🚀 [추가] 왼쪽 상단 서비스 이름 (기존 코드 유지하며 브랜드만 추가) --%>
		<style>
		  .navbar-custom-brand {
		    color: #ffca28 !important; /* 노란색 글씨 */
		    text-shadow: 1px 1px 2px rgba(0,0,0,0.8); /* 얇은 검은 그림자 */
		  }
		  /* 🚀 [추가] 흰색 글자가 어떤 배경에서도 잘 보이게 그림자 추가 */
		  .navbar-nav .nav-link.text-white {
		    text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.8), 0 0 5px rgba(0, 0, 0, 0.5);
		    transition: all 0.3s ease;
		  }
		  .navbar-nav .nav-link.text-white:hover {
		    color: #ffca28 !important;
		    transform: translateY(-2px);
		  }

      /* 🌍 구글 번역기 다크/네온 테마 커스텀 CSS */
      #google_translate_element { margin-left: 15px; display: flex; align-items: center; }
      #google_translate_element select {
        background-color: rgba(0, 242, 254, 0.1);
        color: #00f2fe;
        border: 1px solid rgba(0, 242, 254, 0.4);
        border-radius: 6px;
        padding: 4px 8px;
        font-size: 0.85rem;
        font-weight: bold;
        outline: none;
        cursor: pointer;
        transition: 0.3s;
      }
      #google_translate_element select:hover { background-color: rgba(0, 242, 254, 0.2); }
      #google_translate_element select option { background-color: #111827; color: #fff; }
      .goog-te-gadget { color: transparent !important; font-size: 0 !important; display: flex; align-items: center; }
      .goog-te-gadget .goog-te-combo { margin: 0 !important; }
      
      /* 🚀 구글 상단 거슬리는 배너 완벽하게 숨기기 (네비게이션 가림 방지) */
      .goog-te-banner-frame.skiptranslate, 
      iframe.goog-te-banner-frame { display: none !important; }
      body { top: 0px !important; position: static !important; }
      .VIpgJd-ZVi9od-ORHb-OEVmcd { display: none !important; } /* 번역기 팝업/툴팁 제거 */
      #goog-gt-tt { display: none !important; } /* 원본 텍스트 툴팁 제거 */
		</style>
		
		<a class="navbar-brand fw-bold navbar-custom-brand d-flex align-items-center" href="${ctp}/">
		  토닥이AI
		  <img src="${ctp}/resources/images/ChatGPT Image 2026년 4월 28일 오전 10_12_23.png" alt="토닥이" style="height: 48px; margin-left: 12px; filter: drop-shadow(2px 2px 4px rgba(0,0,0,0.5)); transition: transform 0.3s;" onmouseover="this.style.transform='scale(1.1) rotate(-5deg)'" onmouseout="this.style.transform='scale(1) rotate(0deg)'">
		</a>

    <div class="collapse navbar-collapse justify-content-end" id="collapsibleNavbar">
      <ul class="navbar-nav ms-auto align-items-center"> 
        <li class="nav-item">
          <a class="nav-link text-white notranslate" href="${ctp}/">Home</a>
        </li>

        <%-- 🚀 [로그인 전] sMid가 비어있을 때만 노출 --%>
        <c:if test="${empty sessionScope.sMid}">
          <li class="nav-item">
            <a class="nav-link text-white notranslate" href="${ctp}/member/memberLogin">Login</a>
          </li>
          <li class="nav-item">
            <a class="nav-link text-white notranslate" href="${ctp}/member/memberJoin">Join</a>
          </li>
        </c:if>

        <%-- 🌌 [로그인 후] sMid가 있을 때만 노출 --%>
        <c:if test="${not empty sessionScope.sMid}">
          <li class="nav-item">
            <span class="nav-link fw-bold" style="color: #00f2fe; text-shadow: 0 0 8px rgba(0, 242, 254, 0.8);">
              <strong>${sessionScope.sNickName}</strong>님 🦾
            </span>
          </li>
          
          <%-- 🌍 [추가] V2.0 AI 공유소 메뉴 --%>
          <li class="nav-item">
            <a class="nav-link fw-bold" style="color: #ffca28; text-shadow: 0 0 5px rgba(255, 202, 40, 0.5);" href="${ctp}/ai/publicAiList">🌍 AI 공유소</a>
          </li>
          
          <%-- 💡 [추가] 제안 게시판 메뉴 --%>
          <li class="nav-item">
            <a class="nav-link text-white" href="${ctp}/suggestion/suggestionList">제안 게시판</a>
          </li>

          <%-- ❓ [추가] 문의 게시판 메뉴 --%>
          <li class="nav-item">
            <a class="nav-link text-white" href="${ctp}/board/boardList">문의 게시판</a>
          </li>

          <%-- 📝 [추가] 후기 게시판 메뉴 (경로 수정 완료) --%>
          <li class="nav-item">
            <a class="nav-link text-white" href="${ctp}/review/reviewList">후기 게시판</a>
          </li>
          
          <%-- 관리자 전용 메뉴 --%>
          <c:if test="${sessionScope.sLevel == 0}">
            <li class="nav-item">
              <a class="nav-link fw-bold notranslate" style="color: #ff00cc; text-shadow: 0 0 10px rgba(255, 0, 204, 0.9);" href="${ctp}/admin/adminMain">Admin Panel</a>
            </li>
          </c:if>

          <li class="nav-item">
            <a class="nav-link text-white notranslate" href="${ctp}/member/memberLogout">Logout</a>
          </li>
        </c:if>

        <%-- 🌐 [추가] 구글 다국어 번역 위젯 컨테이너 --%>
        <li class="nav-item">
          <div id="google_translate_element"></div>
        </li>
      </ul>
    </div>
  </div>
</nav>

<%-- 🌍 구글 다국어 번역 API 스크립트 --%>
<script type="text/javascript">
  function googleTranslateElementInit() {
    new google.translate.TranslateElement({
      pageLanguage: 'ko', 
      includedLanguages: 'ko,en,ja,zh-CN,es,fr', // 지원할 언어 목록 (한국어,영어,일본어,중국어,스페인어,프랑스어)
      layout: google.translate.TranslateElement.InlineLayout.SIMPLE,
      autoDisplay: false
    }, 'google_translate_element');
  }
</script>
<script type="text/javascript" src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>