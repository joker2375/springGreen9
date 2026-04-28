<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sinterceptor.AI - 메인</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@900&display=swap" rel="stylesheet">
    
    <style>
        body { background-color: #040814 !important; color: #e0e6ed; overflow-x: hidden; } /* 배경을 어둡게 해야 로봇이 잘 보여! */
        .main-container { margin-top: 150px; position: relative; z-index: 10; }
        .logo-text { color: #00f2fe; font-weight: bold; font-size: 4rem; font-family: 'Poppins', sans-serif; text-shadow: 0 0 15px rgba(0, 242, 254, 0.5); }
        
        /* 🦾 로봇 게이트 연출 스타일 (절대 건드리지 않음!) */
        #robot-gate-container {
            position: fixed; top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            width: 350px !important; height: 350px !important;
            z-index: 9999; display: none; pointer-events: none;
        }
        .screen-tear {
            position: absolute; top: 50%; left: 50%;
            width: 0; height: 2px; background: #00f2fe;
            transform: translate(-50%, -50%);
            box-shadow: 0 0 20px #00f2fe;
        }
        .tear-active { animation: tearAnim 1.2s ease-in-out forwards; }
        @keyframes tearAnim {
            0% { width: 0; opacity: 1; }
            50% { width: 100vw; height: 2px; opacity: 1; }
            100% { width: 100vw; height: 100vh; opacity: 0; background: rgba(0, 242, 254, 0.15); }
        }
        #ai-tracker-robot {
            width: 100%; height: 100%; object-fit: contain;
            opacity: 0; mix-blend-mode: screen; 
            filter: drop-shadow(0 0 25px #00f2fe) brightness(1.2);
        }
        .robot-appear { animation: burstIn 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards; }
        .robot-disappear { animation: burstOut 0.7s ease-in forwards; }
        @keyframes burstIn { 0% { opacity: 0; transform: scale(0.3); } 100% { opacity: 1; transform: scale(1); } }
        @keyframes burstOut { 0% { opacity: 1; transform: scale(1); } 100% { opacity: 0; transform: scale(1.8); } }
        
        .ai-status-box { 
            border: 1px solid #00f2fe; padding: 10px; border-radius: 20px; 
            color: #00f2fe; display: inline-block; margin-bottom: 20px;
            transition: all 0.3s;
        }
    </style>
</head>
<body>

<div id="robot-gate-container">
    <div class="screen-tear" id="tear-effect"></div>
    <img src="${ctp}/resources/images/robot_tracker.png" id="ai-tracker-robot" alt="AI 로봇">
</div>

<div class="container text-center main-container">
    <div class="ai-status-box" id="status-box">
        <span id="system-status-text">AI 시스템 정상 작동 중</span>
    </div>

    <h1 class="logo-text">Sinterceptor.AI</h1>
    <p class="lead" style="color: rgba(224, 230, 237, 0.6);">당신의 일상을 기록하고 AI와 동기화하세요.</p>
    <hr class="my-4" style="width: 50%; border-top: 1px solid rgba(0, 242, 254, 0.3);">

    <c:if test="${empty sMid}">
        <div class="mt-5">
            <p class="text-muted">아직 파트너가 아니신가요? 지금 바로 시작해보세요!</p>
            <a href="${ctp}/member/memberLogin" class="btn btn-primary btn-lg mr-3 px-5">로그인</a>
            <a href="${ctp}/member/memberJoin" class="btn btn-outline-primary btn-lg px-5">회원가입</a>
        </div>
    </c:if>

    <c:if test="${not empty sMid}">
        <div class="mt-5">
            <h3>✨ <span style="color: #00f2fe;">${sNickName}</span> 파트너님, 반갑습니다!</h3>
            <p>현재 동기화 레벨: <span class="badge badge-pill badge-info">Lv.${sLevel}</span></p>
            
            <div class="mt-4 shadow-sm p-4 rounded" style="max-width: 500px; margin: 0 auto; background: rgba(255,255,255,0.05); border: 1px solid rgba(0, 242, 254, 0.2);">
                <a href="${ctp}/ai/chat" class="btn btn-success btn-lg btn-block mb-3">🤖 AI와 대화 시작하기</a>
                <div class="row">
                    <div class="col"><a href="${ctp}/guest/guestList" class="btn btn-outline-secondary btn-block text-white">방명록</a></div>
                    <div class="col"><a href="${ctp}/point/shop" class="btn btn-outline-warning btn-block">포인트 상점</a></div>
                </div>
                <a href="${ctp}/member/memberLogout" class="btn btn-link text-danger mt-3">로그아웃</a>
            </div>
        </div>
    </c:if>
</div>

<script>
    // 🦾 로봇 연출 스크립트 복구
    const container = document.getElementById('robot-gate-container');
    const robot = document.getElementById('ai-tracker-robot');
    const tear = document.getElementById('tear-effect');
    const statusText = document.getElementById('system-status-text');
    const statusBox = document.getElementById('status-box');

    // 5초 뒤에 로봇 등장!
    setTimeout(() => {
        if(container && robot) {
            container.style.display = 'block';
            tear.classList.add('tear-active');
            robot.classList.add('robot-appear');
            statusText.innerText = "경고: 외부 AI 개체 시스템 탈취 시도!";
            statusText.style.color = "#ff00cc";
            statusBox.style.borderColor = "#ff00cc";
            
            setTimeout(() => {
                robot.classList.remove('robot-appear');
                robot.classList.add('robot-disappear');
                setTimeout(() => {
                    container.style.display = 'none';
                    statusText.innerText = "AI 시스템 정상 작동 중";
                    statusText.style.color = "#00f2fe";
                    statusBox.style.borderColor = "#00f2fe";
                }, 700);
            }, 5000); 
        }
    }, 5000);
</script>

</body>
</html>