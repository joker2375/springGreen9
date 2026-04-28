<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor | PROFILE UPDATE</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    body { background-color: #040814 !important; color: #e0e6ed; font-family: 'Noto Sans KR', sans-serif; }
    
    .update-card {
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid rgba(0, 242, 254, 0.2);
      border-radius: 20px;
      padding: 40px;
      backdrop-filter: blur(10px);
      max-width: 600px;
      margin: 0 auto;
    }

    .form-label { color: #00f2fe; font-weight: bold; margin-top: 15px; }
    
    .form-control {
      background: rgba(255, 255, 255, 0.1) !important;
      border: 1px solid rgba(255, 255, 255, 0.2) !important;
      color: #fff !important;
      border-radius: 10px;
      padding: 12px;
    }

    .form-control:focus {
      border-color: #00f2fe !important;
      box-shadow: 0 0 10px rgba(0, 242, 254, 0.3) !important;
    }

    .btn-update {
      background: linear-gradient(45deg, #00f2fe, #ff00cc);
      border: none; color: white; font-weight: bold;
      padding: 15px; border-radius: 12px; width: 100%;
      margin-top: 30px; transition: 0.3s;
    }
    .btn-update:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0, 242, 254, 0.4); }

    .input-group-text {
      background: rgba(0, 242, 254, 0.2) !important;
      color: #00f2fe !important;
      border: 1px solid rgba(0, 242, 254, 0.2) !important;
    }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container mt-5">
  <div class="update-card">
    <h3 class="text-center mb-4 fw-bold"><i class="fa-solid fa-user-pen me-2"></i>정보 수정</h3>
    
    <form name="updateForm" method="post" action="${ctp}/member/memberUpdateOk">
     <div class="mb-3">
		  <label class="form-label">아이디</label>
		  <input type="text" name="mid" value="${vo.mid}" class="form-control" 
		         style="color: #00f2fe !important; font-weight: bold;" readonly />
		  <small style="color: #ffffff !important; opacity: 0.8; margin-top: 5px; display: block;">
		    아이디는 변경할 수 없습니다. 🦾
		  </small>
		</div>

      <div class="mb-3">
        <label class="form-label">비밀번호</label>
        <input type="password" name="pwd" id="pwd" placeholder="새 비밀번호를 입력하세요" class="form-control" required />
      </div>

      <div class="mb-3">
        <label class="form-label">닉네임</label>
        <div class="input-group">
          <input type="text" name="nickName" id="nickName" value="${vo.nickName}" class="form-control" required />
          <button type="button" onclick="nickCheck()" class="input-group-text">중복 확인</button>
        </div>
      </div>

      <div class="mb-3">
        <label class="form-label">이메일</label>
        <input type="email" name="email" value="${vo.email}" class="form-control" required />
      </div>

      <button type="button" onclick="updateCheck()" class="btn-update">수정 완료 🦾</button>
      <input type="hidden" name="point" value="${vo.point}"/> </form>
  </div>
</div>

<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  let nickCheckStatus = 1; // 기본적으로 기존 닉네임은 사용 가능하니까 1로 시작! 🦾

  // 닉네임 중복 체크 (AJAX)
  function nickCheck() {
    let nickName = document.getElementById("nickName").value;
    if(nickName == "${vo.nickName}") {
      alert("현재 사용 중인 닉네임입니다. 🦾");
      nickCheckStatus = 1;
      return;
    }
    
    $.ajax({
      url: "${ctp}/member/memberNickCheck",
      type: "get",
      data: {nickName : nickName},
      success: function(res) {
        if(res == "1") alert("이미 사용 중인 닉네임입니다. 😭");
        else {
          alert("사용 가능한 닉네임입니다! 🦾");
          nickCheckStatus = 1;
        }
      }
    });
  }

  // 최종 제출 전 유효성 검사
  function updateCheck() {
    if(nickCheckStatus == 0) {
      alert("닉네임 중복 확인을 해주세요! 🦾");
      return;
    }
    
    // 비밀번호 길이 체크 등 추가 가능!
    updateForm.submit();
  }
  
  // 닉네임 칸을 수정하면 다시 중복 체크하게 만들기
  document.getElementById("nickName").addEventListener("input", function() {
    nickCheckStatus = 0;
  });
</script>
</body>
</html>