<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Sinterceptor | CREATE AI</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    /* 🦾 기존 스타일 100% 유지 */
    body { background-color: #040814; color: #e0e6ed; font-family: 'Noto Sans KR', sans-serif; }
    .create-card { background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(0, 242, 254, 0.3); border-radius: 20px; padding: 40px; margin-top: 50px; backdrop-filter: blur(10px); position: relative; } /* position 추가 */
    .form-label { color: #00f2fe; font-weight: bold; margin-top: 15px; }
    .form-control { background: rgba(255, 255, 255, 0.08); border: 1px solid rgba(255, 255, 255, 0.1); color: white; border-radius: 10px; }
    .form-control:focus { background: rgba(255, 255, 255, 0.12); border-color: #00f2fe; color: white; box-shadow: 0 0 10px rgba(0, 242, 254, 0.5); }
    .btn-create { background: linear-gradient(45deg, #00f2fe, #ff00cc); border: none; color: white; font-weight: bold; padding: 15px; border-radius: 10px; width: 100%; margin-top: 30px; transition: 0.3s; }
    .btn-create:hover { transform: scale(1.02); box-shadow: 0 0 20px rgba(255, 0, 204, 0.6); }
    #preview { border: 2px solid #00f2fe; box-shadow: 0 0 15px rgba(0, 242, 254, 0.3); object-fit: cover; }
    .form-control::placeholder { color: rgba(255, 255, 255, 0.6) !important; font-size: 0.9em; }
    .text-muted { color: rgba(255, 255, 255, 0.7) !important; }

    /* 🦾 갤러리 전용 추가 스타일 */
    .gallery-item {
      cursor: pointer;
      border: 2px solid transparent;
      transition: 0.3s;
      width: 70px; height: 70px;
      flex-shrink: 0;
    }
    .gallery-item:hover { transform: scale(1.1); border-color: #00f2fe; }
    .gallery-item.selected { border-color: #ff00cc; box-shadow: 0 0 10px #ff00cc; }

    /* 🚀 [추가] 돌아가기 버튼 스타일 🌌 */
    .btn-back { color: rgba(255, 255, 255, 0.5); text-decoration: none; transition: 0.3s; font-size: 0.9rem; display: inline-block; margin-bottom: 20px; }
    .btn-back:hover { color: #00f2fe; transform: translateX(-5px); }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container mb-5">
  <div class="row justify-content-center">
    <div class="col-md-8">
      <div class="create-card">
        
        <a href="${ctp}/member/memberMain" class="btn-back">
          <i class="fa-solid fa-arrow-left-long me-2"></i>대기실로 돌아가기
        </a>

        <h2 class="text-center fw-bold mb-4" style="text-shadow: 0 0 10px #00f2fe;">신규 AI 생성</h2>
        <p class="text-center text-muted mb-5">당신만의 고유한 AI 페르소나를 설계하세요.</p>
        
        <form name="aiForm" method="post" action="${ctp}/ai/aiCreateOk" enctype="multipart/form-data">
          
          <div class="mb-4 text-center">
            <label class="form-label d-block">AI 외형 선택 (갤러리에서 클릭! 🦾)</label>
            <div class="mb-3">
              <img id="preview" src="${ctp}/resources/data/ai/images/noimage.png" width="150px" height="150px" class="rounded-circle">
            </div>
            
            <div class="d-flex overflow-auto p-2 gap-2" style="background: rgba(255,255,255,0.05); border-radius: 15px; border: 1px solid rgba(0,242,254,0.1);">
              <!-- [추가] 직접 업로드 버튼 🦾 -->
              <div class="gallery-item rounded-circle d-flex align-items-center justify-content-center bg-dark" 
                   onclick="document.getElementById('fName').click()" 
                   style="border: 2px dashed #00f2fe;">
                <i class="fa-solid fa-plus text-info"></i>
              </div>
              
              <c:forEach var="i" begin="1" end="10">
                <div class="gallery-item rounded-circle overflow-hidden" onclick="selectAiImg('ai${i}.jpg', event)">
                  <img src="${ctp}/resources/data/ai/images/ai${i}.jpg" width="100%" height="100%" style="object-fit: cover;">
                </div>
              </c:forEach>
              <c:forEach var="i" begin="1" end="10">
                <div class="gallery-item rounded-circle overflow-hidden" onclick="selectAiImg('aim${i}.jpg', event)">
                  <img src="${ctp}/resources/data/ai/images/aim${i}.jpg" width="100%" height="100%" style="object-fit: cover;">
                </div>
              </c:forEach>
            </div>
            <input type="hidden" name="aiImage" id="aiImage" value="noimage.png">
            <input type="file" name="fName" id="fName" style="display:none;" onchange="handleFileUpload(this)">
            <small class="text-muted mt-2 d-block">* 갤러리 이미지를 선택하거나 <b>+ 버튼</b>을 눌러 직접 사진을 업로드하세요.</small>
          </div>

          <div class="mb-3">
            <label class="form-label">AI 이름</label>
            <input type="text" name="aiName" id="aiName" class="form-control" placeholder="예: 홍길동,김말숙">
          </div>
          
          <div class="mb-3">
            <label class="form-label">사용자 호칭</label>
            <input type="text" name="userCall" id="userCall" class="form-control" placeholder="AI가 당신을 뭐라고 부를까요? (예: 길동, 말숙님)">
          </div>

          <div class="mb-3">
            <label class="form-label">성격 및 말투</label>
            <textarea name="persona" id="persona" rows="3" class="form-control" placeholder="성격(까칠함, 다정함)과 자주 쓰는 말투(반말, 경어)를 적어주세요."></textarea>
          </div>

          <div class="mb-3">
            <label class="form-label">배경 스토리</label>
            <textarea name="backstory" id="backstory" rows="4" class="form-control" placeholder="이 AI는 어디서 만나는건가요? 어떤 사연이 있나요? 상세할수록 대화가 즐거워집니다!"></textarea>
          </div>

          <button type="button" id="btnCreate" onclick="fCheck()" class="btn-create">AI 생성하기 🦾</button>
        </form>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  function selectAiImg(fileName, event) {
    document.getElementById('preview').src = "${ctp}/resources/data/ai/images/" + fileName;
    document.getElementById('aiImage').value = fileName;
    
    // 파일 업로드 초기화 🦾
    document.getElementById('fName').value = "";
    
    const items = document.querySelectorAll('.gallery-item');
    items.forEach(item => item.classList.remove('selected'));
    
    if(event) {
        event.currentTarget.classList.add('selected');
    }
  }

  // [추가] 직접 파일 업로드 핸들러 🦾
  function handleFileUpload(input) {
    if (input.files && input.files[0]) {
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('preview').src = e.target.result;
        document.getElementById('aiImage').value = "uploaded"; // 표시용
      };
      reader.readAsDataURL(input.files[0]);
      
      // 갤러리 선택 해제
      const items = document.querySelectorAll('.gallery-item');
      items.forEach(item => item.classList.remove('selected'));
    }
  }

  function fCheck() {
    let aiName = document.getElementById("aiName").value;
    let userCall = document.getElementById("userCall").value;
    let persona = document.getElementById("persona").value;
    let backstory = document.getElementById("backstory").value;

    if(aiName.trim() == "") {
      alert("AI 이름을 입력해 주세요!");
      document.getElementById("aiName").focus();
    }
    else if(userCall.trim() == "") {
      alert("사용자 호칭을 입력해 주세요!");
      document.getElementById("userCall").focus();
    }
    else if(persona.trim() == "") {
      alert("성격 및 말투를 입력해 주세요!");
      document.getElementById("persona").focus();
    }
    else if(backstory.trim() == "") {
      alert("배경 스토리를 입력해 주세요!");
      document.getElementById("backstory").focus();
    }
    else {
      let btn = document.getElementById("btnCreate");
      btn.disabled = true;
      btn.innerHTML = "AI 창조 중... 🦾";
      btn.style.opacity = "0.6";

      document.aiForm.submit(); 
    }
  }
</script>
</body>
</html>