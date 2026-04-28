<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  String today = java.time.LocalDate.now().toString();
  pageContext.setAttribute("today", today);
%>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 회원가입</title>
  
  <%@ include file="/WEB-INF/views/include/bs5.jsp" %>
  <script src="//t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
  <link rel="stylesheet" type="text/css" href="${ctp}/resources/css/orangeLink.css"/>
  <script src="${ctp}/resources/js/woo.js"></script>

  <style>
    body { 
        background-color: #040814; 
        color: #e0e6ed; 
        background-image: 
          radial-gradient(circle at 10% 10%, rgba(0, 242, 254, 0.1) 0%, rgba(4, 8, 20, 0) 50%),
          radial-gradient(circle at 90% 90%, rgba(255, 0, 204, 0.08) 0%, rgba(4, 8, 20, 0) 50%);
    }
    .container { 
      max-width: 800px; 
      margin-top: 50px; 
      margin-bottom: 80px; 
      background: rgba(255,255,255,0.02); 
      padding: 40px; 
      border-radius: 20px; 
      border: 1px solid rgba(0, 242, 254, 0.2); 
      backdrop-filter: blur(10px);
      position: relative;
      overflow: hidden;
    }
    
    .container::before {
      content: "";
      position: absolute;
      top: -100%;
      left: 0;
      width: 100%;
      height: 100%;
      background: linear-gradient(transparent, rgba(0, 242, 254, 0.03), transparent);
      animation: scan 6s linear infinite;
      pointer-events: none;
    }
    @keyframes scan {
      0% { top: -100%; }
      100% { top: 100%; }
    }

    .input-group-text { 
      background-color: rgba(255,255,255,0.1) !important; 
      color: #00f2fe !important; 
      border: 1px solid #333; 
      min-width: 110px; 
      justify-content: center; 
      font-weight: bold; 
    }
    .form-control, .form-select { 
      background-color: rgba(255,255,255,0.05) !important; 
      color: #ffffff !important;
      border: 1px solid #444; 
      border-radius: 8px !important;
    }
    .form-select option {
      color: #000000 !important; 
      background-color: #ffffff !important;
    }
    .form-control:focus, .form-select:focus { 
      background-color: rgba(255,255,255,0.1) !important; 
      color: #ffffff !important; 
      border-color: #00f2fe; 
      box-shadow: 0 0 10px rgba(0, 242, 254, 0.4); 
    }
    .btn-secondary { background-color: #222; border: 1px solid #444; transition: 0.3s; }
    .btn-secondary:hover { background-color: #00f2fe; color: #000; border-color: #00f2fe; }
    .gender-label { color: #ffffff !important; margin-left: 5px; margin-right: 15px; cursor: pointer; }
    
    .btn-join-final {
      background: linear-gradient(45deg, #00f2fe, #4facfe, #ff00cc);
      background-size: 200% auto;
      color: white !important;
      border: none;
      border-radius: 30px;
      transition: 0.5s;
      font-weight: 800;
      letter-spacing: 1px;
    }
    .btn-join-final:hover {
      background-position: right center;
      transform: translateY(-3px);
      box-shadow: 0 10px 20px rgba(0, 242, 254, 0.4);
    }
  </style>

  <script>
    'use strict';
    let idCheckSw = 0;
    let nickCheckSw = 0;
    
    let regMid = /^[a-zA-Z0-9_]{4,20}$/;
    let regNickName = /^[a-zA-Z가-힣0-9_]{2,20}$/; 
    let regName = /^[가-힣a-zA-Z]{2,20}$/;

    function fCheck() {
        let mid = document.myform.mid.value.trim();
        let pwd = document.myform.pwd.value.trim();
        let name = document.myform.name.value.trim();
        let nickName = document.myform.nickName.value.trim();
        let email1 = document.myform.email1.value.trim();
        
        if(!regMid.test(mid)) { alert("아이디는 4~20자 영문, 숫자, 밑줄(_)만 가능합니다."); document.myform.mid.focus(); return false; }
        if(pwd.length < 4 || pwd.length > 20) { alert("비밀번호는 4~20자 이내로 입력하세요."); document.myform.pwd.focus(); return false; }
        if(!regName.test(name)) { alert("성명은 한글과 영문만 가능합니다."); document.myform.name.focus(); return false; }
        if(!regNickName.test(nickName)) { alert("닉네임 형식을 확인하세요."); document.myform.nickName.focus(); return false; }
        if(email1 == "") { alert("이메일을 입력하세요."); document.myform.email1.focus(); return false; }

        if(idCheckSw == 0) { alert("아이디 중복체크를 완료해주세요."); return false; }
        if(nickCheckSw == 0) { alert("닉네임 중복체크를 완료해주세요."); return false; }

        // reCAPTCHA 체크 (클라이언트 사이드)
        var response = grecaptcha.getResponse();
        if(response.length == 0) { alert("리캡차를 확인해주세요."); return false; }

        let email2 = document.myform.email2.value;
        if(email2 == "etc") {
            email2 = document.myform.email_etc.value;
            if(email2 == "") {
                alert("이메일 도메인을 직접 입력해주세요.");
                document.myform.email_etc.focus();
                return false;
            }
        }
        document.myform.email.value = email1 + "@" + email2;
        document.myform.tel.value = document.myform.tel1.value + "-" + document.myform.tel2.value + "-" + document.myform.tel3.value;
        
        let address = "";
        let postcode = document.myform.postcode.value;
        if(postcode != "") {
            address = postcode + "/" + document.myform.roadAddress.value + "/" + document.myform.detailAddress.value + "/" + document.myform.extraAddress.value;
        }
        document.myform.address.value = address;

        // ⭐ [수정 부분] 가입 성공 알림창 추가 🦾
        Swal.fire({
            icon: 'success',
            title: '가입을 축하합니다!',
            html: '<b style="color:#00f2fe;">' + nickName + '</b>님, Sinterceptor의 가족이 되신 것을 환영합니다! 🦾',
            background: '#040814',
            color: '#fff',
            confirmButtonColor: '#00f2fe',
            confirmButtonText: '시스템 접속하기 🚀'
        }).then((result) => {
            if (result.isConfirmed) {
                document.myform.submit(); // 확인 버튼을 눌렀을 때만 폼 전송!
            }
        });
    }

    function idCheck() {
        let mid = $("#mid").val();
        if(!regMid.test(mid)) { alert("아이디 형식이 올바르지 않습니다."); return false; }
        $.ajax({
            url : "${ctp}/member/memberIdCheck",
            type : "get",
            data : {mid : mid},
            success : function(res) {
                if(res != "0") alert("이미 사용 중인 아이디입니다.");
                else {
                    alert("사용 가능한 아이디입니다.");
                    idCheckSw = 1;
                    $("#mid").attr("readonly", true);
                    $("#mid").css("background-color", "rgba(0, 242, 254, 0.1)");
                }
            }
        });
    }

    function nickCheck() {
        let nickName = $("#nickName").val();
        if(!regNickName.test(nickName)) { alert("닉네임 형식을 확인하세요."); return false; }
        $.ajax({
            url : "${ctp}/member/memberNickCheck",
            type : "get",
            data : {nickName : nickName},
            success : function(res) {
                if(res != "0") alert("이미 사용 중인 닉네임입니다.");
                else {
                    alert("사용 가능한 닉네임입니다.");
                    nickCheckSw = 1;
                    $("#nickName").attr("readonly", true);
                    $("#nickName").css("background-color", "rgba(0, 242, 254, 0.1)");
                }
            }
        });
    }

    function sendVerifyEmail() {
        let email1 = $("#email1").val().trim();
        let email2 = $("#email2").val();
        if(email1 == "") { alert("이메일을 먼저 입력하세요."); $("#email1").focus(); return false; }
        
        let email = email1 + "@" + email2;
        
        $.ajax({
            url : "${ctp}/member/memberEmailSend",
            type : "post",
            data : {email : email},
            success : function(res) {
                if(res != "0") {
                    alert("인증코드가 발송되었습니다. 이메일을 확인하세요.");
                    serverVerifyCode = res;
                }
                else alert("이메일 발송 실패. 다시 시도하세요.");
            }
        });
    }

    function checkVerifyCode() {
        // 이메일 인증 기능 제거됨
    }

    // 이메일 선택 변경 시 직접 입력창 제어
    function emailSelect() {
        let email2 = document.myform.email2.value;
        if(email2 == "etc") {
            document.getElementById("email_etc").style.display = "block";
            document.getElementById("email_etc").focus();
        }
        else {
            document.getElementById("email_etc").style.display = "none";
        }
    }
  </script>
  <script src="https://www.google.com/recaptcha/api.js"></script>
</head>
<body>

<div class="container">
  <div class="text-center mb-5">
      <h2 style="color: #00f2fe; font-weight: 900; letter-spacing: 2px;">JOIN SINTERCEPTOR</h2>
      <p style="color: rgba(255,255,255,0.4); font-size: 0.9rem;">당신의 데이터를 연결하는 첫 번째 단계입니다.</p>
  </div>
  
  <form name="myform" method="post" action="${ctp}/member/memberJoin">
    
    <div class="input-group mb-3">
      <div class="input-group-text">아이디</div>
      <input type="text" class="form-control" name="mid" id="mid" placeholder="4~20자 영문, 숫자" required />
      <button type="button" class="btn btn-secondary" onclick="idCheck()">중복체크</button>
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">비밀번호</div>
      <input type="password" class="form-control" name="pwd" id="pwd" placeholder="4~20자 비밀번호" required />
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">성명</div>
      <input type="text" class="form-control" name="name" id="name" placeholder="실명을 입력하세요" required />
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">닉네임</div>
      <input type="text" class="form-control" name="nickName" id="nickName" placeholder="AI가 부를 별명" required />
      <button type="button" class="btn btn-secondary" onclick="nickCheck()">중복체크</button>
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">성별</div>
      <div class="form-control d-flex justify-content-start align-items-center">
        <input type="radio" name="gender" id="male" value="남자" checked> <label for="male" class="gender-label">남자</label>
        <input type="radio" name="gender" id="female" value="여자"> <label for="female" class="gender-label">여자</label>
      </div>
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">생일</div>
      <input type="date" name="birthday" class="form-control" value="${today}" />
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">연락처</div>
      <select name="tel1" class="form-select" style="max-width: 100px;">
        <option value="010">010</option>
        <option value="02">02</option>
      </select>
      <input type="text" name="tel2" class="form-control" maxlength="4" required />
      <input type="text" name="tel3" class="form-control" maxlength="4" required />
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">직업</div>
      <select name="job" id="job" class="form-select">
        <option value="학생">학생</option>
        <option value="회사원">회사원</option>
        <option value="공무원">공무원</option>
        <option value="군인">군인</option>
        <option value="의사">의사</option>
        <option value="자영업">자영업</option>
        <option value="기타" selected>기타</option>
      </select>
    </div>

    <div class="input-group mb-3">
      <div class="input-group-text">이메일</div>
      <input type="text" name="email1" id="email1" class="form-control" placeholder="이메일 아이디" required />
      <span class="input-group-text">@</span>
      <select name="email2" id="email2" class="form-select" onchange="emailSelect()">
        <option value="naver.com">naver.com</option>
        <option value="gmail.com">gmail.com</option>
        <option value="daum.net">daum.net</option>
        <option value="etc">직접입력</option>
      </select>
      <input type="text" name="email_etc" id="email_etc" class="form-control ms-2" placeholder="도메인 입력" style="display:none;" />
    </div>

    <div class="mb-3 d-flex justify-content-center">
      <div class="g-recaptcha" data-sitekey="6LcdOawsAAAAAMqLig2okPlP_JXeof1zQENfqnKc"></div>
    </div>

    <div class="mb-3">
      <div class="input-group mb-1">
        <div class="input-group-text">주소</div>
        <input type="text" name="postcode" id="sample6_postcode" class="form-control" placeholder="우편번호" readonly>
        <button type="button" class="btn btn-secondary" onclick="sample6_execDaumPostcode()">주소찾기</button>
      </div>
      <input type="text" name="roadAddress" id="sample6_address" class="form-control mb-1" placeholder="기본주소" readonly>
      <input type="text" name="detailAddress" id="sample6_detailAddress" class="form-control mb-1" placeholder="상세주소">
      <input type="text" name="extraAddress" id="sample6_extraAddress" class="form-control" placeholder="참고항목" readonly>
    </div>

    <div class="text-center mt-5">
      <button type="button" class="btn btn-join-final fw-bold px-5 py-2" onclick="fCheck()">시스템 가입 승인</button>
    </div>

    <input type="hidden" name="tel" />
    <input type="hidden" name="address" />
    <input type="hidden" name="email" />
  </form>
</div>

</body>
</html>