<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>토닥이.AI | 로그인</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;800&display=swap" rel="stylesheet">
  
  <style>
    :root {
        --bg-color: #040814; 
        --point-neon: #00f2fe;
        --point-warm: #ff00cc;
        --card-bg: rgba(255, 255, 255, 0.03);
    }

    body {
      background-color: var(--bg-color);
      background-image: 
          radial-gradient(circle at 10% 10%, rgba(0, 242, 254, 0.1) 0%, rgba(4, 8, 20, 0) 50%),
          radial-gradient(circle at 90% 90%, rgba(255, 0, 204, 0.08) 0%, rgba(4, 8, 20, 0) 50%);
      color: #e0e6ed;
      height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      overflow: hidden; /* 배경 애니메이션용 */
    }

    /* 🛡️ 로그인 컨테이너 강화 */
    .login-container {
      width: 100%;
      max-width: 450px;
      padding: 40px;
      background: var(--card-bg);
      border-radius: 20px;
      border: 1px solid rgba(0, 242, 254, 0.2);
      backdrop-filter: blur(15px);
      box-shadow: 0 0 30px rgba(0, 242, 254, 0.1);
      position: relative;
      overflow: hidden;
    }

    /* 📡 스캔 라인 효과 추가 🦾 */
    .login-container::before {
      content: "";
      position: absolute;
      top: -100%;
      left: 0;
      width: 100%;
      height: 100%;
      background: linear-gradient(transparent, rgba(0, 242, 254, 0.05), transparent);
      animation: scan 4s linear infinite;
    }

    @keyframes scan {
      0% { top: -100%; }
      100% { top: 100%; }
    }

    .login-logo {
      font-family: 'Poppins', sans-serif;
      font-size: 2.2rem;
      font-weight: 800;
      text-align: center;
      margin-bottom: 30px;
      color: #fff;
      text-shadow: 0 0 10px rgba(0, 242, 254, 0.5);
    }
    .login-logo span { color: var(--point-neon); animation: pulse 2s infinite; }
    
    @keyframes pulse {
      0%, 100% { opacity: 1; }
      50% { opacity: 0.5; }
    }

    .form-control {
      background-color: rgba(255, 255, 255, 0.05) !important;
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #fff !important;
      border-radius: 12px;
      padding: 14px;
      margin-bottom: 20px;
      transition: 0.3s;
    }
    .form-control:focus {
      border-color: var(--point-neon);
      box-shadow: 0 0 15px rgba(0, 242, 254, 0.3);
      background-color: rgba(255, 255, 255, 0.1) !important;
    }

    .btn-login {
      width: 100%;
      padding: 16px;
      border-radius: 30px;
      background: linear-gradient(45deg, #00f2fe, #4facfe, #ff00cc);
      background-size: 200% auto;
      border: none;
      color: #fff;
      font-weight: 800;
      font-size: 1.1rem;
      transition: 0.4s;
      cursor: pointer;
      letter-spacing: 2px;
      text-transform: uppercase;
    }
    .btn-login:hover {
      transform: translateY(-3px) scale(1.02);
      background-position: right center;
      box-shadow: 0 10px 25px rgba(255, 0, 204, 0.4);
    }

    .login-footer {
      margin-top: 30px;
      text-align: center;
      font-size: 0.9rem;
      color: rgba(255, 255, 255, 0.4);
    }
    .login-footer a {
      color: var(--point-neon);
      text-decoration: none;
      margin: 0 10px;
      font-weight: 600;
    }
    .login-footer a:hover { color: var(--point-warm); text-decoration: underline; }
  </style>
</head>
<body>

  <div class="login-container">
    <div class="login-logo">토닥이<span>.</span>AI</div>
    
    <form name="myform" method="post" action="${ctp}/member/memberLogin" onsubmit="return loginCheck()">
      <div class="mb-3">
        <input type="text" name="mid" id="mid" class="form-control" placeholder="IDENTIFICATION (ID)" required autofocus />
      </div>
      <div class="mb-4">
        <input type="password" name="pwd" id="pwd" class="form-control" placeholder="ACCESS CODE (PW)" required />
      </div>
      
      <button type="submit" class="btn-login" id="loginBtn">SYSTEM ACCESS</button>
      
      <div class="login-footer">
        <a href="${ctp}/member/memberJoin">회원가입</a> | 
        <a href="${ctp}/">홈으로 돌아가기</a>
      </div>
    </form>
  </div>

  <script>
    // 🦾 로그인 버튼 클릭 시 간단한 효과
    function loginCheck() {
      const btn = document.getElementById('loginBtn');
      btn.innerHTML = '<span class="spinner-border spinner-border-sm"></span> VERIFYING...';
      btn.style.opacity = '0.8';
      return true;
    }
  </script>

</body>
</html>