<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>토닥이AI - 우수 AI 공유소</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    body {
      background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
      color: #fff;
      font-family: 'Noto Sans KR', sans-serif;
      min-height: 100vh;
    }
    .ai-card {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(10px);
      border-radius: 20px;
      overflow: hidden;
      transition: all 0.3s;
      margin-bottom: 30px;
      border: 1px solid rgba(255, 255, 255, 0.2);
    }
    .ai-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 15px 30px rgba(0,0,0,0.3);
      border-color: rgba(255, 202, 40, 0.5);
    }
    .ai-img {
      width: 100%;
      height: 200px;
      object-fit: cover;
    }
    .ai-name {
      font-size: 1.5rem;
      font-weight: 700;
      color: #ffca28;
    }
    .btn-chat {
      background: linear-gradient(45deg, #00f2fe, #4facfe);
      border: none;
      color: #fff;
      font-weight: 600;
      border-radius: 10px;
    }
    .btn-chat:hover {
      background: linear-gradient(45deg, #4facfe, #00f2fe);
      color: #fff;
    }
    .badge {
      background: rgba(255, 255, 255, 0.2);
      color: #fff;
      padding: 5px 10px;
      border-radius: 15px;
      font-size: 0.85rem;
    }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container mt-5">
  <div class="text-start mb-3">
    <a href="${ctp}/member/memberMain" class="btn btn-outline-info btn-sm">
      <i class="fa-solid fa-house-user"></i> 대기실
    </a>
  </div>

  <div class="d-flex justify-content-between align-items-center mb-5">
    <h2 class="fw-bold" style="text-shadow: 0 0 15px rgba(255, 202, 40, 0.6); color: #ffca28;">🌍 우수 AI 공유소</h2>
    <span class="badge" style="background:#ff9ed0;">다른 유저들이 만든 기발한 AI를 만나보세요!</span>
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
            <div class="ai-name mb-2">${vo.aiName} <span class="badge" style="background:#ff9ed0; font-size:12px;">💖 ${vo.affinity}</span></div>
            <p class="small text-warning mb-1"><i class="fa-solid fa-user"></i> 제작자: ${vo.mid}</p>
            <p class="text-muted small mb-3 text-truncate" style="opacity: 0.7;">${vo.backstory}</p>
            
            <div class="mb-3"><span class="badge">#${vo.userCall}</span></div>
            
            <div class="d-grid gap-2">
              <button onclick="location.href='${ctp}/ai/aiChat?idx=${vo.idx}'" class="btn btn-chat">대화 시작하기 💬</button>
              
              <!-- 관리자 전용 삭제(공유 해제) 버튼 -->
              <c:if test="${sLevel == 0}">
                <button onclick="adminAiDeleteCheck(${vo.idx}, '${vo.aiName}')" class="btn btn-danger btn-sm mt-1" style="border-radius: 10px;">관리자 권한으로 삭제 🚫</button>
              </c:if>
            </div>
          </div>
        </div>
      </div>
    </c:forEach>
    
    <c:if test="${empty vos}">
      <div class="col-12 text-center mt-5">
        <h4 class="text-muted">현재 공개된 AI가 없습니다.</h4>
        <p>나만의 멋진 AI를 만들고 공유해 보세요!</p>
        <a href="${ctp}/ai/aiCreate" class="btn btn-outline-warning mt-3">새로운 AI 생성하러 가기</a>
      </div>
    </c:if>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  function adminAiDeleteCheck(idx, aiName) {
    Swal.fire({
      title: '관리자 권한 삭제',
      text: aiName + " AI를 우수 공유소에서 강제로 삭제(공유 해제)하시겠습니까?",
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#d33',
      cancelButtonColor: '#aaa',
      confirmButtonText: '네, 삭제합니다',
      cancelButtonText: '취소'
    }).then((result) => {
      if (result.isConfirmed) {
        location.href = "${ctp}/ai/aiPublicToggle?idx=" + idx + "&isPublic=N";
      }
    });
  }
</script>
</body>
</html>
