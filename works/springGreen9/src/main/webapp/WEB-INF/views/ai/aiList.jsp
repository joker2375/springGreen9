<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Sinterceptor | AI LIST</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    /* 🦾 기존 스타일 100% 유지 */
    body { 
      background: #040814 !important;
      background-image: 
        radial-gradient(at 0% 0%, rgba(0, 242, 254, 0.15) 0px, transparent 50%),
        radial-gradient(at 100% 100%, rgba(255, 0, 204, 0.15) 0px, transparent 50%),
        radial-gradient(at 50% 50%, rgba(10, 25, 49, 1) 0px, transparent 100%) !important;
      background-attachment: fixed !important;
      min-height: 100vh;
      color: #e0e6ed; 
      font-family: 'Noto Sans KR', sans-serif; 
      margin: 0; padding: 0;
      overflow-x: hidden;
    }
    .stars-container { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; pointer-events: none; }
    .stars-small { width: 1px; height: 1px; background: transparent; box-shadow: 10vw 20vh #fff, 25vw 50vh #fff, 40vw 10vh #fff, 55vw 80vh #fff, 70vw 30vh #fff, 85vw 60vh #fff, 15vw 90vh #fff, 35vw 40vh #fff, 50vw 20vh #fff, 65vw 70vh #fff, 80vw 10vh #fff, 95vw 50vh #fff, 5vw 35vh #fff, 20vw 75vh #fff, 45vw 55vh #fff, 60vw 15vh #fff, 75vw 85vh #fff, 90vw 45vh #fff; animation: twinkle-small 3s infinite; }
    .stars-medium { width: 2px; height: 2px; background: transparent; box-shadow: 12vw 15vh #fff, 28vw 45vh #fff, 42vw 85vh #fff, 58vw 35vh #fff, 72vw 65vh #fff, 88vw 25vh #fff, 8vw 75vh #fff, 22vw 10vh #fff, 38vw 60vh #fff, 52vw 95vh #fff, 68vw 5vh #fff, 82vw 40vh #fff, 98vw 80vh #fff, 18vw 25vh #fff, 33vw 65vh #fff, 48vw 5vh #fff, 63vw 45vh #fff, 78vw 90vh #fff; animation: twinkle-medium 4s infinite; }
    @keyframes twinkle-small { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; transform: scale(1.2); } }
    @keyframes twinkle-medium { 0%, 100% { opacity: 0.8; } 50% { opacity: 0.2; transform: scale(0.8); } }
    .star-container-shooting { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -1; pointer-events: none; }
    .shooting-star { position: absolute; height: 2px; background: linear-gradient(-45deg, #fff, rgba(0, 0, 255, 0)); filter: drop-shadow(0 0 6px #fff); opacity: 0; animation: tail 3000ms ease-in-out infinite, shooting 3000ms ease-in-out infinite; }
    @keyframes tail { 0% { width: 0; } 30% { width: 100px; } 100% { width: 0; } }
    @keyframes shooting { 0% { transform: translateX(0); opacity: 0; } 10% { opacity: 1; } 100% { transform: translateX(-500px); opacity: 0; } }
    .shooting-star:nth-child(1) { top: 15%; left: 85%; animation-delay: 0s; }
    .shooting-star:nth-child(2) { top: 45%; left: 95%; animation-delay: 1.5s; }
    .shooting-star:nth-child(3) { top: 70%; left: 80%; animation-delay: 3s; }
    .ai-card { background: rgba(255, 255, 255, 0.02); border: 1px solid rgba(0, 242, 254, 0.1); border-radius: 24px; transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); overflow: hidden; margin-bottom: 30px; backdrop-filter: blur(20px); box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37); }
    .ai-card:hover { transform: translateY(-15px) scale(1.03); border-color: #00f2fe; box-shadow: 0 0 30px rgba(0, 242, 254, 0.3); }
    .ai-img { width: 100%; height: 220px; object-fit: cover; border-bottom: 1px solid rgba(0, 242, 254, 0.1); filter: brightness(0.9); }
    .ai-name { background: linear-gradient(to right, #00f2fe, #ffffff); -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-weight: 800; font-size: 1.4rem; }
    .btn-chat { background: linear-gradient(45deg, #00f2fe, #ff00cc); border: none; color: white; font-weight: bold; border-radius: 12px; width: 100%; padding: 12px; box-shadow: 0 4px 15px rgba(0, 242, 254, 0.3); transition: 0.3s; }
    .badge { background: rgba(0, 242, 254, 0.1) !important; color: #00f2fe !important; border: 1px solid rgba(0, 242, 254, 0.3) !important; padding: 5px 10px !important; }
  </style>
</head>
<body>
<div class="stars-container">
  <div class="stars-small"></div>
  <div class="stars-medium"></div>
</div>

<div class="star-container-shooting">
  <div class="shooting-star"></div>
  <div class="shooting-star"></div>
  <div class="shooting-star"></div>
</div>

<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container mt-5">
  <div class="text-start mb-3">
    <a href="${ctp}/member/memberMain" class="btn btn-outline-info btn-sm">
      <i class="fa-solid fa-house-user"></i>대기실
    </a>
  </div>

  <div class="d-flex justify-content-between align-items-center mb-5">
    <h2 class="fw-bold" style="text-shadow: 0 0 15px rgba(0, 242, 254, 0.6);">내가 만든 AI 🌌</h2>
    <a href="${ctp}/ai/aiCreate" class="btn btn-outline-info btn-sm" style="border-radius: 10px;">새로운 AI 생성 🦾</a>
  </div>
  
  <div class="row">
    <c:forEach var="vo" items="${vos}">
      <div class="col-md-4 col-sm-6">
        <div class="ai-card">
          <c:if test="${empty vo.aiImage}">
            <img src="${ctp}/images/noimage.png" class="ai-img">
          </c:if>
              
          <c:if test="${!empty vo.aiImage}">
            <img src="${ctp}/resources/data/ai/images/${vo.aiImage}" class="ai-img">
          </c:if>
          <div class="p-4">
            <div class="ai-name mb-2">${vo.aiName} <span class="badge" style="background:#ff9ed0; font-size:12px; color:white;">💖 ${vo.affinity}</span></div>
            
            <p class="text-muted small mb-3 text-truncate" style="opacity: 0.7;">${vo.backstory}</p>
            
            <div class="mb-3"><span class="badge">#${vo.userCall}</span></div>
            
            <div class="d-grid gap-2">
              <button onclick="location.href='${ctp}/ai/aiChat?idx=${vo.idx}'" class="btn btn-chat">대화 시작하기 💬</button>
              
              <div class="d-flex justify-content-between mt-1">
                <c:if test="${vo.isPublic == 'N' || empty vo.isPublic}">
                  <button onclick="aiShareCheck(${vo.idx}, '${vo.aiName}')" class="btn btn-outline-warning btn-sm" style="border-radius: 10px; width:48%;">공유하기 🌍</button>
                </c:if>
                <c:if test="${vo.isPublic == 'Y'}">
                  <button onclick="location.href='${ctp}/ai/aiPublicToggle?idx=${vo.idx}&isPublic=N'" class="btn btn-warning btn-sm" style="border-radius: 10px; width:48%;">공유해제 🔒</button>
                </c:if>
                <button onclick="aiDeleteCheck(${vo.idx}, '${vo.aiName}')" class="btn btn-outline-danger btn-sm" style="border-radius: 10px; border-color: rgba(255,0,0,0.3); color: rgba(255,255,255,0.5); width:48%;">AI 삭제 💥</button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  function aiDeleteCheck(idx, aiName) {
    let ans = confirm(aiName + " AI를 정말 삭제시키겠습니까?\n삭제된 데이터는 우주 저편으로 사라져 복구할 수 복구할 수 없습니다. 🌌");
    if(!ans) return false;
    location.href = "${ctp}/ai/aiDelete?idx=" + idx;
  }
  
  function aiShareCheck(idx, aiName) {
    Swal.fire({
      title: '정말 공유하실건가요?',
      text: aiName + " AI가 우수 공유소에 등록되어 다른 모든 사용자도 대화할 수 있게 됩니다!",
      icon: 'question',
      showCancelButton: true,
      confirmButtonColor: '#ffca28',
      cancelButtonColor: '#aaa',
      confirmButtonText: '네, 공유합니다! 🌍',
      cancelButtonText: '취소'
    }).then((result) => {
      if (result.isConfirmed) {
        location.href = "${ctp}/ai/aiPublicToggle?idx=" + idx + "&isPublic=Y";
      }
    });
  }
</script>

</body>
</html>