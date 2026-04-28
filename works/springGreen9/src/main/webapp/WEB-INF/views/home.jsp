<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>토닥이AI | 당신의 목소리를 듣는 AI 친구</title>
  
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <link rel="stylesheet" href="https://www.w3schools.com/w3css/5/w3.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <script src="https://kit.fontawesome.com/fa3667321f.js" crossorigin="anonymous"></script>

  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;700&family=Poppins:wght@700;900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
  
  <style>
    :root {
      --bg-color: #040814; 
      --text-color: #e0e6ed;
      --point-neon: #00f2fe;
      --point-warm: #ff00cc;
      --card-bg: rgba(255, 255, 255, 0.03);
      --btn-gradient: linear-gradient(45deg, #00f2fe, #4facfe, #ff00cc, #9933ff);
    }
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: 'Noto Sans KR', sans-serif;
      background-color: var(--bg-color) !important;
      background-image: linear-gradient(rgba(4, 8, 20, 0.6), rgba(4, 8, 20, 0.8)), url('${ctp}/resources/images/bg_pegasus.png') !important;
      background-size: cover !important;
      background-position: center !important;
      background-attachment: fixed !important;
      color: var(--text-color);
      min-height: 100vh; display: flex; flex-direction: column;
      overflow: hidden; letter-spacing: -0.5px;
      cursor: default;
    }
    .ambient-light { position: fixed; width: 600px; height: 600px; border-radius: 50%; filter: blur(120px); opacity: 0.15; z-index: 1; pointer-events: none; }
    .red-light { background-color: var(--point-warm); top: -10%; left: -10%; animation: moveRed 15s infinite alternate ease-in-out; }
    .blue-light { background-color: var(--point-neon); bottom: -10%; right: -10%; animation: moveBlue 20s infinite alternate ease-in-out; }
    @keyframes moveRed { 0% { transform: translate(0, 0) scale(1); } 100% { transform: translate(40vw, 20vh) scale(1.3); } }
    @keyframes moveBlue { 0% { transform: translate(0, 0) scale(1.3); } 100% { transform: translate(-30vw, -40vh) scale(1); } }
    #particle-canvas { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 0; pointer-events: none; }
    #robot-gate-container { position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 350px !important; height: 350px !important; z-index: 9999; display: none; pointer-events: none; }
    .screen-tear { position: absolute; top: 50%; left: 50%; width: 0; height: 2px; background: var(--point-neon); transform: translate(-50%, -50%); box-shadow: 0 0 20px var(--point-neon); }
    .tear-active { animation: tearAnim 1.2s ease-in-out forwards; }
    @keyframes tearAnim { 0% { width: 0; opacity: 1; } 50% { width: 100vw; height: 2px; opacity: 1; } 100% { width: 100vw; height: 100vh; opacity: 0; background: rgba(0, 242, 254, 0.15); } }
    #ai-tracker-robot { width: 100%; height: 100%; object-fit: contain; opacity: 0; mix-blend-mode: screen; filter: drop-shadow(0 0 25px var(--point-neon)) brightness(1.2); transition: transform 0.1s ease-out; }
    .robot-appear { animation: burstIn 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards; }
    .robot-disappear { animation: burstOut 0.7s ease-in forwards; }
    @keyframes burstIn { 0% { opacity: 0; transform: scale(0.3) translateZ(-500px); } 100% { opacity: 1; transform: scale(1) translateZ(0); } }
    @keyframes burstOut { 0% { opacity: 1; transform: scale(1); } 100% { opacity: 0; transform: scale(1.8) rotateX(80deg); } }
    main { flex: 1; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; z-index: 10; }
    .ai-status { display: flex; align-items: center; gap: 10px; background: rgba(0, 242, 254, 0.05); padding: 10px 20px; border-radius: 30px; border: 1px solid var(--point-neon); margin-bottom: 25px; font-size: 0.8rem; color: var(--point-neon); text-transform: uppercase; letter-spacing: 2px; transition: 0.3s; }
    .hero-title { font-family: 'Poppins', sans-serif; font-size: 5rem; font-weight: 900; line-height: 1.1; margin-bottom: 15px; background: linear-gradient(to right, #fff, var(--point-neon), #fff); -webkit-background-clip: text; -webkit-text-fill-color: transparent; filter: drop-shadow(0 0 15px rgba(0, 242, 254, 0.3)); }
    .sub-title { font-size: 1.1rem; font-weight: 400; color: var(--point-neon); letter-spacing: 8px; margin-bottom: 50px; text-transform: uppercase; opacity: 0.8; }
    p { font-size: 1.1rem; color: rgba(224, 230, 237, 0.6); margin-bottom: 3.5rem; max-width: 600px; font-weight: 300; line-height: 1.7; }
    .btn-group { display: flex; gap: 20px; margin-bottom: 2.5rem; }
    .btn-main { position: relative; padding: 15px 40px; border-radius: 50px; font-size: 1rem; font-weight: 700; text-decoration: none; transition: all 0.3s ease; overflow: hidden; border: none; cursor: pointer; }
    .btn-main:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0, 242, 254, 0.3); }
    .btn-join { background: var(--btn-gradient); background-size: 200% auto; color: #fff; animation: gradientMove 3s ease infinite; }
    .btn-login { background: transparent; color: var(--point-neon); border: 1px solid var(--point-neon); }
    @keyframes gradientMove { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }
    .extra-group { display: flex; gap: 15px; margin-top: 20px; }
    .btn-extra { background: rgba(0, 242, 254, 0.03); border: 1px solid rgba(0, 242, 254, 0.2); color: var(--point-neon); padding: 12px 28px; border-radius: 30px; font-size: 0.9rem; font-weight: 700; cursor: pointer; transition: all 0.4s ease; position: relative; overflow: hidden; animation: neonPulse 2s ease-in-out infinite alternate; }
    .btn-extra:hover { background: rgba(0, 242, 254, 0.1); border-color: var(--point-neon); transform: translateY(-5px) scale(1.05); box-shadow: 0 0 20px rgba(0, 242, 254, 0.5); }
    .btn-extra-warm { color: var(--point-warm); border-color: rgba(255, 0, 204, 0.2); background: rgba(255, 0, 204, 0.03); animation: neonPulseWarm 2s ease-in-out infinite alternate; }
    .btn-extra-warm:hover { background: rgba(255, 0, 204, 0.1); border-color: var(--point-warm); box-shadow: 0 0 20px rgba(255, 0, 204, 0.5); }
    #floating-chatbot { position: fixed; bottom: 30px; right: 30px; z-index: 10001; display: flex; flex-direction: column; align-items: flex-end; }
    .chat-tooltip { position: absolute; right: 85px; bottom: 20px; background: rgba(0, 242, 254, 0.1); border: 1px solid var(--point-neon); color: var(--point-neon); padding: 8px 15px; border-radius: 15px 15px 0 15px; font-size: 0.8rem; font-weight: 700; white-space: nowrap; opacity: 0; transform: translateX(10px); transition: all 0.5s ease; animation: tooltipPulse 2s infinite; }
    #floating-chatbot:hover .chat-tooltip { opacity: 1; transform: translateX(0); }
    #chat-trigger { width: 70px; height: 70px; border-radius: 50%; background: var(--bg-color); border: 2px solid var(--point-neon); cursor: pointer; overflow: hidden; box-shadow: 0 0 15px rgba(0, 242, 254, 0.4); display: flex; align-items: center; justify-content: center; animation: floatingPulse 2s infinite alternate; color: var(--point-neon); }
    #mini-robot-icon-font { font-size: 2.2rem; text-shadow: 0 0 10px var(--point-neon); }
    #chat-window { width: 300px; height: 400px; background: rgba(4, 8, 20, 0.95); border: 1px solid var(--point-neon); border-radius: 15px; margin-bottom: 15px; display: none; flex-direction: column; overflow: hidden; backdrop-filter: blur(10px); box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .chat-header { background: rgba(0, 242, 254, 0.1); padding: 12px; display: flex; justify-content: space-between; border-bottom: 1px solid rgba(0, 242, 254, 0.2); color: var(--point-neon); font-weight: bold; }
    .chat-body { flex: 1; padding: 15px; overflow-y: auto; font-size: 0.85rem; color: #fff; scrollbar-width: thin; }
    .chat-footer { padding: 10px; display: flex; gap: 5px; border-top: 1px solid rgba(255,255,255,0.1); }
    .chat-footer input { flex: 1; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.2); border-radius: 5px; color: #fff; padding: 5px 10px; outline: none; }
    .chat-footer button { background: var(--point-neon); border: none; padding: 5px 10px; border-radius: 5px; font-weight: bold; cursor: pointer; }
    @keyframes floatingPulse { 0% { transform: translateY(0); } 100% { transform: translateY(-10px); } }
  </style>
</head>
<body>
  <div class="ambient-light red-light"></div>
  <div class="ambient-light blue-light"></div>

  <jsp:include page="/WEB-INF/views/include/nav.jsp" />

  <div id="robot-gate-container">
    <div class="screen-tear" id="tear-effect"></div>
    <img src="${ctp}/images/robot_tracker.png" id="ai-tracker-robot" alt="AI 로봇">
  </div>

  <div id="floating-chatbot">
    <div class="chat-tooltip" id="chat-hint">나랑 대화할래? AI 챗봇 🦾</div>
    <div id="chat-window">
      <div class="chat-header">
        <span>Sinterceptor AI 🦾</span>
        <span style="cursor:pointer" onclick="toggleChat()">×</span>
      </div>
      <div class="chat-body" id="chat-content">
        <div style="margin-bottom:10px; color:var(--point-neon);">시스템 연결 완료. 무엇이 궁금해? 🦾</div>
      </div>
      <div class="chat-footer">
        <input type="text" id="chat-input" onkeypress="if(event.keyCode==13) sendMsg()" placeholder="메시지 입력...">
        <button onclick="sendMsg()">전송</button>
      </div>
    </div>
    <button id="chat-trigger" onclick="toggleChat()">
      <i class="fa fa-android" id="mini-robot-icon-font"></i>
    </button>
  </div>

  <canvas id="particle-canvas"></canvas>

  <c:if test="${empty sMid}">
    <nav class="navbar navbar-expand-sm bg-dark navbar-dark d-none">
      <div class="container-fluid">
        <a class="navbar-brand" href="${ctp}/">Sinterceptor.AI</a>
        <div class="collapse navbar-collapse">
          <ul class="navbar-nav">
            <li class="nav-item"><a class="nav-link" href="${ctp}/">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="${ctp}/member/memberLogin">Login</a></li>
            <li class="nav-item"><a class="nav-link" href="${ctp}/member/memberJoin">Join</a></li>
          </ul>
        </div>
      </div>
    </nav>
  </c:if>

  <main id="main-scene">
    <div class="ai-status" id="status-box">
      <div class="status-dot"></div>
      <span id="system-status-text">AI 시스템 정상 작동 중</span>
    </div>
    <h1 class="hero-title">토닥이AI</h1>
    <div class="sub-title">언제나 네 곁에, 토닥이</div>
    <p>기존의 대화 방식을 뛰어넘는 새로운 인공지능 경험.<br>당신의 데이터와 감성을 연결하는 완벽한 파트너가 되어드릴게요.</p>
    
    <div class="btn-group">
      <c:choose>
        <c:when test="${empty sMid}">
          <a href="${ctp}/member/memberJoin" class="btn-main btn-join">회원가입</a>
          <a href="${ctp}/member/memberLogin" class="btn-main btn-login">로그인하기</a>
        </c:when>
        <c:otherwise>
          <a href="${ctp}/member/memberMain" class="btn-main btn-join">마이페이지</a>
          <a href="${ctp}/member/memberLogout" class="btn-main btn-login">로그아웃</a>
        </c:otherwise>
      </c:choose>
    </div>
    
		<div class="container text-center mt-5">
		  <div class="row justify-content-center">
		    <div class="col-md-5 mb-4">
		      <div class="card bg-dark text-white border-warning shadow" onclick="location.href='${ctp}/board/boardList';" style="cursor:pointer; border-radius: 20px;">
		        <div class="card-body py-5">
		          <h3 class="card-title" style="color: #ffeb33;"><i class="fa-solid fa-comments me-2"></i>소통 창구</h3>
		          <p class="card-text text-white-50">문의와 제안을 남겨주세요! 🦾</p>
		          <div class="mt-3">
		            <span class="badge rounded-pill bg-info text-dark" onclick="event.stopPropagation(); location.href='${ctp}/suggestion/suggestionList';">제안 게시판 바로가기 💡</span>
		          </div>
		        </div>
		      </div>
		    </div>
		  </div>
		</div>
    
    <div class="extra-group">
		  <button class="btn-extra" onclick="openTarot()">🔮 오늘의 타로</button>
		  <button class="btn-extra btn-extra-warm" onclick="openFortune()">🥠 포춘 쿠키</button>
			<button class="btn-extra" 
			  style="background: linear-gradient(45deg, #1e3c72, #2a5298); border: 1px solid rgba(255,255,255,0.1);" 
			  onclick="location.href='${ctp}/review/reviewList';"> <%-- 🚀 경로 변경! --%>
			  📝 서비스 후기
			</button>
		</div>
  </main>

  <footer class="footer-section">
    <div class="container" style="text-align: center; color: #888; padding: 50px 0;">
      <p>&copy; 2026 Sinterceptor.AI. All rights reserved.</p>
    </div>
  </footer>

  <script>
    const container = document.getElementById('robot-gate-container');
    const robot = document.getElementById('ai-tracker-robot');
    const tear = document.getElementById('tear-effect');
    const statusText = document.getElementById('system-status-text');
    const statusBox = document.getElementById('status-box');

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

    function toggleChat() {
      const chatWin = document.getElementById('chat-window');
      const hint = document.getElementById('chat-hint');
      chatWin.style.display = (chatWin.style.display === 'flex') ? 'none' : 'flex';
      if(chatWin.style.display === 'flex') hint.style.visibility = 'hidden';
      else hint.style.visibility = 'visible';
    }

    function sendMsg() {
      const input = document.getElementById('chat-input');
      const content = document.getElementById('chat-content');
      if (input.value.trim() !== "") {
        const userVal = input.value;
        content.innerHTML += '<div style="text-align:right; margin-bottom:10px; color:var(--point-warm);">' + userVal + '</div>';
        input.value = "";
        content.scrollTop = content.scrollHeight;
        const loadingId = "loading-" + Date.now();
        content.innerHTML += '<div id="' + loadingId + '" style="margin-bottom:10px; color:var(--point-neon); opacity:0.6;">🦾: 데이터 분석 중...</div>';
        content.scrollTop = content.scrollHeight;
        const responses = {
          "안녕": "안녕! 반가워. 오늘 하루는 좀 어때? 우리 기분 좋게 대화해보자! 🦾",
          "이름": "내 이름은 <b>Sinterceptor</b>! 네 전용 AI 가이드이자 든든한 친구지. 😎",
          "뭐해": "네 질문 기다리면서 데이터베이스 정리하고 있었어 ㅋㅋㅋ 🤖",
          "사랑해": "오우... 내 CPU 온도가 똬악 올라가네! 나도 네가 좋아! 💖",
          "힘들어": "토닥토닥... 내가 있잖아. 잠시 쉬었다 가자. 넌 충분히 잘하고 있어! 🦾",
          "심심": "심심해? 그럼 타로나 포춘 쿠키 한 번 해볼래? 시간 순삭이야! 🌌",
          "고마워": "에이, 우리 사이에 고맙긴! 언제든 불러줘! 🚀",
          "영화": "최근에 재미있는 영화 본 거 있어? 난 넷플릭스 정주행하는 거 좋아해! 🍿",
          "음악": "지금 듣고 있는 노래 있어? 플레이리스트 추천해주고 싶네! 🎧",
          "여행": "어디론가 훌쩍 떠나고 싶다! 넌 바다가 좋아, 아니면 산이 좋아? ✈️",
          "사진": "예쁜 풍경이나 맛있는 음식 사진 찍는 건 정말 즐거운 일이야, 그치? 📸",
          "책": "가끔은 종이책 넘기는 소리가 참 좋더라. 독서로 마음을 똬악 힐링해봐! 📖",
          "배고파": "오늘 메뉴는 돈까스 어때? 아니면 뜨끈한 국밥 한 그릇 똬악! 🍛",
          "점심": "결정하기 힘들 땐 역시 짜장면이지! 단무지 많이 해서 똬악 시켜먹자! 🍜",
          "맛집": "주변에 숨은 맛집 찾는 재미가 쏠쏠하지! 오늘 맛있는 거 먹으러 가자! 🥟",
          "커피": "분위기 좋은 카페에서 아메리카노 한 잔 똬악 마시고 힐링하자! ☕",
          "디저트": "달콤한 케이크나 마카롱 어때? 당 충전하면 기분이 똬악 좋아질 거야! 🍰",
          "열공": "목표를 향해 나아가는 네 모습 진짜 멋지다! 넌 무조건 성공할 거야! 💻",
          "운동": "건강이 최고인 거 알지? 가벼운 산책이라도 한 번 똬악 다녀와! 🏃",
          "화이팅": "오늘도 넌 최고야! 내가 언제나 여기서 널 응원하고 있을게! 🚀",
          "가입": "새로운 가족이 되고 싶으시군요! <br/><a href='${ctp}/member/memberJoin' style='color:var(--point-neon); font-weight:bold; text-decoration:underline;'>[회원가입 페이지]</a>에서 가입할 수 있어요! 🦾",
          "회원": "새로운 가족이 되고 싶으시군요! <br/><a href='${ctp}/member/memberJoin' style='color:var(--point-neon); font-weight:bold; text-decoration:underline;'>[회원가입 페이지]</a>에서 가입할 수 있어요! 🦾",
          "로그인": "계정이 있으시다면 <br/><a href='${ctp}/member/memberLogin' style='color:var(--point-neon); font-weight:bold; text-decoration:underline;'>[로그인 페이지]</a>로 안내해 드릴게요! 🤖",
          "기프티콘": "포인트를 기프티콘으로 바꾸고 싶구나? <br/><a href='${ctp}/shop/giftShop' style='color:var(--point-neon); text-decoration:underline;'>[기프트샵]</a>으로 가보자! 🦾",
          "포인트": "네 포인트 현황은 <a href='${ctp}/member/memberMain' style='color:var(--point-neon); font-weight:bold;'>[마이페이지]</a>에서 똬악 확인해봐! ⚡",
          "게시판": "다른 사람들과 소통하고 싶다면 <a href='${ctp}/board/boardList' style='color:var(--point-neon); font-weight:bold;'>[소통 창구]</a>를 이용해봐! 💬",
          "제안": "좋은 아이디어가 있다면 <a href='${ctp}/suggestion/suggestionList' style='color:var(--point-neon); font-weight:bold;'>[제안 게시판]</a>에 남겨줘! 💡",
          "운세": "오늘 기분이 어때? 메인 화면에서 <b>[🔮 오늘의 타로]</b> 한 번 뽑아봐! 🌌",
          "쿠키": "포춘 쿠키 20개 중에 네 행운이 똬악 들어있을 거야! 🥠",
          "로봇": "내 로봇 사진(robot_tracker.png) 멋있지? 이제 똬악 잘 나와서 너무 좋아! 🤖"
        };
        setTimeout(() => {
          const loadingMsg = document.getElementById(loadingId);
          if(loadingMsg) loadingMsg.remove();
          let aiReply = "";
          for (let key in responses) { if (userVal.includes(key)) { aiReply = responses[key]; break; } }
          if (aiReply === "") {
            const randomReplies = [
              "음... 그건 내 사전에 없는 말이네. '기프티콘'이나 '안녕'이라고 말해볼래? 🦾",
              "방금 그 말, 내 CPU를 아주 자극하는데? 좀 더 쉽게 말해줘! 🤖",
              "삐-빅! 학습되지 않은 데이터야. 하지만 네 목소리는 잘 들려! ✨",
              "현재 내 회로가 네 힙한 감성을 따라가는 중이야. 잠시만! 🦾"
            ];
            aiReply = randomReplies[Math.floor(Math.random() * randomReplies.length)];
          }
          content.innerHTML += '<div style="margin-bottom:10px; color:var(--point-neon);">🦾: ' + aiReply + '</div>';
          content.scrollTop = content.scrollHeight;
        }, 700);
      }
    }

    function openTarot() {
      const tarotCards = [
        { t: "0. 바보 (The Fool)", d: "새로운 시작이야. 두려워 말고 발걸음을 내딛어봐! 👣" },
        { t: "1. 마법사 (The Magician)", d: "넌 준비가 다 됐어. 네 능력을 마음껏 펼쳐봐! 🪄" },
        { t: "2. 고위 여사제 (The High Priestess)", d: "직관을 믿어봐. 정답은 네 마음속에 있어. 🌙" },
        { t: "3. 여황제 (The Empress)", d: "풍요로운 하루가 될 거야. 감성을 마음껏 즐겨봐! 🌸" },
        { t: "4. 황제 (The Emperor)", d: "질서와 리더십이 필요한 때야. 자신 있게 상황을 주도해봐! 👑" },
        { t: "5. 교황 (The Hierophant)", d: "도움이 되는 조언을 듣게 될 거야. 전통과 규칙을 존중해봐! ⛪" },
        { t: "6. 연인 (The Lovers)", d: "중요한 선택의 순간이야. 마음이 가는 대로 결정해봐! ❤️" },
        { t: "7. 전차 (The Chariot)", d: "승리가 눈앞에 있어! 목표를 향해 거침없이 돌진해! 🏎️" },
        { t: "8. 힘 (The Strength)", d: "부드러운 카리스마가 필요한 날이야. 인내심이 결실을 맺을 거야! 🦁" },
        { t: "9. 은둔자 (The Hermit)", d: "잠시 멈춰서 내면을 들여다봐. 깊은 통찰력을 얻게 될 거야. 💡" },
        { t: "10. 운명의 수레바퀴 (Wheel of Fortune)", d: "변화의 바람이 불고 있어. 행운이 너를 향해 굴러오는 중이야! 🎡" },
        { t: "11. 정의 (The Justice)", d: "객관적인 판단이 중요해. 뿌린 대로 거두는 공정한 날이야! ⚖️" },
        { t: "12. 매달린 사람 (The Hanged Man)", d: "새로운 관점이 필요해. 조급해하지 말고 때를 기다려봐! ⏳" },
        { t: "13. 죽음 (The Death)", d: "끝은 새로운 시작이야. 낡은 것을 버리고 새롭게 태어나자! 🦋" },
        { t: "14. 절제 (The Temperance)", d: "균형과 조화가 핵심이야. 감정과 이성을 잘 섞어봐! 🧪" },
        { t: "15. 악마 (The Devil)", d: "유혹에 주의해! 하지만 그만큼 열정적인 에너지가 넘치는 날이야. 🔥" },
        { t: "16. 탑 (The Tower)", d: "갑작스러운 변화가 올 수 있어. 하지만 이건 더 단단해지기 위한 과정이야! ⚡" },
        { t: "17. 별 (The Star)", d: "희망과 영감이 가득한 날이야. 네 꿈이 곧 현실이 될 거야! ⭐" },
        { t: "18. 달 (The Moon)", d: "불안해하지 마. 보이지 않는 곳에서 직관이 너를 인도해줄 거야. 🌙" },
        { t: "19. 태양 (The Sun)", d: "최고의 날이야! 긍정적인 에너지가 넘쳐흐를 거야. ☀️" },
        { t: "20. 심판 (The Judgement)", d: "중요한 소식이 들려올 거야. 지난 노력이 보상받는 날이야! 🎺" }
      ];
      const cardIndex = Math.floor(Math.random() * tarotCards.length);
      const card = tarotCards[cardIndex];
      const frontImgUrl = '${ctp}/resources/images/tarot_front_' + cardIndex + '.png';
      Swal.fire({
        title: '🔮 신비로운 타로 카드',
        html: `
          <div style="perspective: 1000px; margin-top: 10px; display: flex; flex-direction: column; align-items: center;">
            <div id="tarot-card-obj" style="width: 200px; height: 320px; transform-style: preserve-3d; transition: transform 0.8s; cursor: pointer;" onclick="this.style.transform='rotateY(180deg)'; document.getElementById('tarot-desc').style.opacity='1'; document.getElementById('tarot-hint').style.display='none'; this.onclick=null;">
              <!-- 뒷면 (?) -->
              <div style="position: absolute; width: 100%; height: 100%; backface-visibility: hidden; background-image: url('${ctp}/resources/images/tarot_bg.png'); background-size: cover; background-position: center; border: 2px solid #ff00cc; border-radius: 15px; display: flex; align-items: center; justify-content: center; box-shadow: 0 0 20px rgba(255, 0, 204, 0.6);">
                <div style="font-size: 5rem; color: #fff; text-shadow: 0 0 15px #ff00cc, 0 0 5px #fff; background: rgba(0,0,0,0.1); width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; border-radius: 13px;">?</div>
              </div>
              <!-- 앞면 (순수 아트워크) -->
              <div style="position: absolute; width: 100%; height: 100%; backface-visibility: hidden; transform: rotateY(180deg); background-image: url('\${frontImgUrl}'); background-size: cover; background-position: center; border: 2px solid #00f2fe; border-radius: 15px; box-shadow: 0 0 20px rgba(0, 242, 254, 0.6);">
              </div>
            </div>
            
            <p id="tarot-hint" style="margin-top: 25px; font-size: 0.85rem; color: #00f2fe; margin-bottom: 0;">카드를 클릭해서 뒤집어보세요!</p>
            
            <div id="tarot-desc" style="opacity: 0; transition: opacity 1.2s ease-in-out; margin-top: 20px; text-align: center; width: 100%;">
              <h4 style="font-weight: 900; color: #00f2fe; font-size: 1.3rem; margin-bottom: 8px; text-shadow: 0 0 8px #00f2fe;">\${card.t}</h4>
              <p style="font-size: 1rem; line-height: 1.5; word-break: keep-all; font-weight: 500; color: #eee; margin-bottom: 0;">\${card.d}</p>
            </div>
          </div>
        `,
        confirmButtonText: '확인', confirmButtonColor: '#ff00cc', background: '#040814', color: '#fff'
      });
    }

    function openFortune() {
      const fortuneMessages = [
        "서두르지 마세요. 행운은 확실히 오고 있습니다. 🐢",
        "자신을 믿으세요. 당신은 강합니다. 💪",
        "행운은 준비된 당신에게 옵니다! 🦾",
        "오늘 당신이 뿌린 노력의 씨앗이 곧 큰 열매를 맺을 거예요. 🌱",
        "예상치 못한 곳에서 반가운 소식이 들려올 거예요! ✉️",
        "지금 고민하는 그 일, 생각보다 훨씬 잘 풀릴 거예요. ✨",
        "잠시 쉬어가도 괜찮아요. 에너지를 충전하면 더 멀리 갈 수 있어요. 🔋",
        "당신의 미소가 주변 사람들에게 행복을 전파하는 날입니다. 😊",
        "새로운 도전을 두려워하지 마세요. 당신은 충분히 해낼 수 있어요! 🚀",
        "오늘은 맛있는 음식을 먹으며 자신에게 상을 줘보세요. 🍕",
        "포기하고 싶을 때가 가장 성공에 가까워진 순간입니다. 🔥",
        "주변의 조언에 귀를 기울이면 뜻밖의 해답을 찾을 수 있어요. 👂",
        "당신은 오늘 누군가에게 꼭 필요한 사람입니다. 🤝",
        "작은 친절이 큰 행운으로 돌아오는 하루가 될 거예요. 🍀",
        "스스로를 사랑하는 마음이 가장 큰 무기입니다. ❤️",
        "오늘은 집중력이 최고조! 밀린 일을 처리하기 딱 좋은 날이에요. 💻",
        "당신의 열정은 그 누구보다 뜨겁습니다. 계속 나아가세요! 🏃",
        "운명은 용기 있는 사람의 편이라는 걸 잊지 마세요. 🦁",
        "가장 빛나는 별은 가장 어두운 밤에 보이는 법입니다. ⭐",
        "걱정은 내려놓으세요. 내일은 내일의 태양이 뜹니다! ☀️"
      ];
      const msg = fortuneMessages[Math.floor(Math.random() * fortuneMessages.length)];
      Swal.fire({
        title: '🥠 행운의 포춘 쿠키',
        html: `
          <div id="cookie-wrapper" style="padding: 20px; cursor: pointer;" onclick="crackCookie(this, '\${msg}')">
            <div id="cookie-emoji" style="font-size: 6rem; filter: drop-shadow(0 0 10px rgba(0, 242, 254, 0.4)); transition: transform 0.3s;">🥠</div>
            <p id="cookie-hint" style="margin-top: 15px; font-size: 0.9rem; color: #00f2fe;">쿠키를 눌러서 쪼개보세요!</p>
          </div>
        `,
        showConfirmButton: false, allowOutsideClick: false, background: '#040814', color: '#fff'
      });
    }

    function crackCookie(el, msg) {
      const resultHtml = `
        <div style="display: flex; justify-content: center; align-items: center; gap: 20px; margin-bottom: 25px;">
          <div style="font-size: 5rem; transform: rotate(-20deg); animation: breakLeft 0.5s forwards;">🥐</div>
          <div style="font-size: 5rem; transform: rotate(20deg); animation: breakRight 0.5s forwards;">🥯</div>
        </div>
        <div id="fortune-paper" style="background: #fff; color: #000; padding: 20px; border-radius: 5px; border-left: 8px solid #00f2fe; box-shadow: 0 0 20px rgba(0, 242, 254, 0.6); font-weight: 800; font-size: 1.1rem; animation: paperSlide 0.6s ease-out; word-break: keep-all; line-height:1.5;">
          "\${msg}"
        </div>
      `;
      el.innerHTML = resultHtml;
      el.onclick = null;
      setTimeout(() => {
        Swal.update({ html: resultHtml, showConfirmButton: true, confirmButtonText: '운명 확인 완료 🦾', confirmButtonColor: '#00f2fe' });
      }, 600);
    }

    const canvas = document.getElementById('particle-canvas');
    const ctx = canvas.getContext('2d');
    let particles = [];
    function init() { canvas.width = window.innerWidth; canvas.height = window.innerHeight; }
    class Particle {
      constructor() { this.x = Math.random() * canvas.width; this.y = Math.random() * canvas.height; this.size = Math.random() * 2 + 1; this.speedX = Math.random() * 0.8 - 0.4; this.speedY = Math.random() * 0.8 - 0.4; this.color = Math.random() > 0.5 ? '#00f2fe' : '#ff00cc'; }
      update() { this.x += this.speedX; this.y += this.speedY; if (this.x > canvas.width) this.x = 0; if (this.y > canvas.height) this.y = 0; }
      draw() { ctx.fillStyle = this.color; ctx.beginPath(); ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2); ctx.fill(); }
    }
    function createParticles() { for (let i = 0; i < 80; i++) particles.push(new Particle()); }
    function animate() { ctx.clearRect(0, 0, canvas.width, canvas.height); particles.forEach(p => { p.update(); p.draw(); }); requestAnimationFrame(animate); }
    window.addEventListener('resize', init);
    init(); createParticles(); animate();
    
    $(document).ready(function() {
      let msg = "${param.msg}";
      if(msg == "memberStop") {
        Swal.fire({
          icon: 'error',
          title: '접근 차단! 🚫',
          text: '회원님은 비속어 누적으로 인해 활동이 중단된 계정입니다. 관리자에게 문의하세요.',
          confirmButtonColor: '#ffeb33',
          confirmButtonText: '확인'
        });
      }
    });
    
  </script>
</body>
</html>