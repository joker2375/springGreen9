<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor | CHAT WITH ${vo.aiName}</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    /* 🦾 기존 스타일 100% 유지 */
    body { 
      min-height: 100vh; margin: 0; padding: 0; overflow-x: hidden; overflow-y: auto;
      background-color: #222;
      background-size: cover;
      background-position: center;
      transition: background-image 0.5s ease-in-out;
      display: flex; align-items: center; justify-content: center;
    }
    
    .navbar, .footer-section, .container, .container-fluid, nav, footer {
      background-color: transparent !important;
      background: none !important;
      border: none !important;
    }
          
    .phone-wrapper {
      width: 100%; max-width: 400px; height: 85vh; min-height: 600px; max-height: 850px;
      background: #babcce; /* 카카오톡 기본 채팅방 배경색 */
      border: 12px solid #1a1a1a; border-radius: 40px;
      margin: 20px auto; display: flex; flex-direction: column;
      box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
      position: relative; overflow: hidden; box-sizing: border-box;
    }

    .phone-header { 
      padding: 20px 15px 15px; 
      text-align: center; 
      background: #babcce; /* 카카오톡 헤더 색상 일치 */
      border-bottom: 1px solid rgba(0, 0, 0, 0.05); 
      position: relative; flex-shrink: 0; box-sizing: border-box;
    }
    
    .btn-exit {
      position: absolute;
      left: 15px;
      top: 25px;
      color: #333; /* 카톡 테마에 맞춰 어두운 색 */
      font-size: 1.5rem;
      text-decoration: none;
      transition: 0.3s;
      z-index: 10;
    }
    .btn-exit:hover { color: #000; transform: translateX(-3px); }

    .user-stats-badge {
      position: absolute;
      right: 15px;
      top: 25px;
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 5px;
      z-index: 10;
    }
    .badge-item {
      background: rgba(0, 0, 0, 0.5);
      color: white;
      padding: 2px 8px;
      border-radius: 12px;
      font-size: 0.7rem;
      font-weight: bold;
      border: 1px solid rgba(255, 255, 255, 0.2);
    }
    .point-active {
      border-color: #ffeb33;
      color: #ffeb33;
    }

    .ai-pfp { width: 70px; height: 70px; border-radius: 30%; border: 1px solid rgba(0,0,0,0.1); object-fit: cover; } /* 카톡 프사는 살짝 둥근 사각형 */
    .ai-name { display: block; color: #333; font-weight: bold; margin-top: 10px; font-size: 1.2rem; }
    .chat-view { flex: 1; overflow-y: auto; overflow-x: hidden; padding: 15px; display: flex; flex-direction: column; gap: 15px; background-color: #babcce; box-sizing: border-box; }
    .msg-bubble { position: relative; max-width: 75%; padding: 10px 15px; border-radius: 12px; font-size: 0.95rem; line-height: 1.4; box-shadow: 0 1px 2px rgba(0,0,0,0.1); word-break: break-word; box-sizing: border-box; }
    .ai-msg { align-self: flex-start; background: #ffffff; color: #333; margin-left: 5px; border-top-left-radius: 2px; }
    .ai-msg::before { content: ''; position: absolute; top: 8px; left: -8px; border-width: 6px 8px 6px 0; border-style: solid; border-color: transparent #ffffff transparent transparent; }
    .user-msg { align-self: flex-end; background: #fae100; color: #333; margin-right: 5px; border-top-right-radius: 2px; } /* 카카오톡 노란색 */
    .user-msg::after { content: ''; position: absolute; top: 8px; right: -8px; border-width: 6px 0 6px 8px; border-style: solid; border-color: transparent transparent transparent #fae100; }
    .phone-footer { padding: 10px 15px; background: #ffffff; display: flex; align-items: center; gap: 8px; border-top: 1px solid rgba(0,0,0,0.1); flex-shrink: 0; box-sizing: border-box; width: 100%; }
    .msg-input { flex: 1; min-width: 0; border: none; border-radius: 20px; padding: 10px 15px; outline: none; background: #f0f0f0; box-sizing: border-box; width: 100%; }
    .btn-send { flex-shrink: 0; background: #fae100; color: #333; border: none; border-radius: 50%; width: 40px; height: 40px; font-weight: bold; display: flex; align-items: center; justify-content: center; }

    .modal-content { background: rgba(0, 0, 0, 0.85) !important; color: white; border: 1px solid #ffeb33; border-radius: 25px; backdrop-filter: blur(10px); }
    .modal-header { border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
    .btn-confirm { background: #ffeb33; color: black; font-weight: bold; border-radius: 15px; padding: 10px 20px; width: 100%; border: none; }
    
    /* 🤖 AI 타이핑 로딩 애니메이션 (추가) */
    .typing { font-size: 1.2rem; display: flex; align-items: center; gap: 3px; }
    .typing span { width: 5px; height: 5px; background: #888; border-radius: 50%; display: inline-block; animation: blink 1.4s infinite; }
    .typing span:nth-child(2) { animation-delay: 0.2s; }
    .typing span:nth-child(3) { animation-delay: 0.4s; }
    @keyframes blink { 0% { opacity: 0.1; } 20% { opacity: 1; } 100% { opacity: 0.1; } }
    
    /* 🎭 행동/감정 묘사 텍스트 스타일 */
    .action-text { color: #6c757d; font-style: italic; font-weight: bold; background: rgba(108, 117, 125, 0.15); padding: 0 4px; border-radius: 4px; }
    
    /* 🖼️ 이미지 업로드 프리뷰 스타일 */
    .image-preview-container { display: none; position: absolute; bottom: 70px; left: 20px; right: 20px; background: rgba(255,255,255,0.9); padding: 10px; border-radius: 15px; box-shadow: 0 -5px 15px rgba(0,0,0,0.1); z-index: 50; }
    .preview-img { width: 60px; height: 60px; object-fit: cover; border-radius: 10px; border: 2px solid #fae100; }
    .btn-remove-preview { position: absolute; top: -5px; right: -5px; background: #ff4d4d; color: white; border: none; border-radius: 50%; width: 20px; height: 20px; font-size: 12px; line-height: 1; }
  </style>
</head>
<body>

<div class="modal fade" id="warningModal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content text-center">
      <div class="modal-header justify-content-center">
        <h5 class="modal-title fw-bold" style="color: #ffeb33;"><i class="fa-solid fa-circle-exclamation me-2"></i>AI 채팅 이용 안내</h5>
      </div>
      <div class="modal-body py-4">
        <p class="mb-3">본 채팅 서비스는 AI 페르소나와 대화하며<br/>포인트를 획득하는 공간입니다. 🦾</p>
        <ul class="text-start small text-white-50 mx-auto" style="max-width: 80%; list-style: none; padding: 0;">
          <li class="mb-2"><i class="fa-solid fa-check me-2 text-info"></i> 비속어나 부적절한 언어 사용은 금지됩니다.</li>
          <li class="mb-2"><i class="fa-solid fa-check me-2 text-info"></i> 성적인 사진과 영상은 절대 금지입니다.</li>
          <li class="mb-2"><i class="fa-solid fa-check me-2 text-info"></i> 모든 대화는 시스템 개선을 위해 로그로 저장됩니다.</li>
          <li class="mb-2"><i class="fa-solid fa-check me-2 text-info"></i> 대화 100회당 100P가 자동 지급됩니다.</li>
        </ul>
      </div>
      <div class="modal-footer border-0">
        <button type="button" class="btn-confirm" data-bs-dismiss="modal">내용을 확인했습니다 🦾</button>
      </div>
    </div>
  </div>
</div>

<div class="container">
  <div class="phone-wrapper">
    <div class="phone-header">
      <a href="${ctp}/ai/aiList" class="btn-exit" title="목록으로">
        <i class="fa-solid fa-chevron-left"></i>
      </a>

      <div class="user-stats-badge">
        <div class="badge-item">채팅 <span id="chatCount">0</span>/<span id="targetCount">100</span></div>
        <div class="badge-item point-active"><i class="fa-solid fa-coins"></i> <span id="totalPoints">${sVO.point == null ? 0 : sVO.point}</span>P</div>
        <div class="badge-item" style="background:#ff9ed0; color:#fff;">💖 <span id="affinityScore">${vo.affinity}</span></div>
      </div>
      
      <img src="${ctp}/resources/data/ai/images/${vo.aiImage}" class="ai-pfp" alt="AI Profile">
      <span class="ai-name">${vo.aiName}</span>
      <button class="btn btn-sm" title="음성 듣기 (추후 업데이트 예정)" style="opacity:0.5; cursor:not-allowed; border:none; background:transparent; color:#888;"><i class="fa-solid fa-volume-up"></i></button>
      <button id="btnPhotoReq" class="btn btn-sm" style="background:#fae100; color:#333; border:none; font-weight:bold; padding:2px 8px; border-radius:10px;" onclick="reqPhoto()">📸 사진요청</button>
    </div>

    <div class="chat-view" id="chatView">
      <c:forEach var="log" items="${chatLogs}">
        <c:if test="${not empty log.userMsg}">
          <c:choose>
            <c:when test="${fn:startsWith(log.userMsg, '시스템:')}">
              <div class="text-center my-1"><span class="badge" style="background:rgba(0,0,0,0.2); font-weight:normal; padding:5px 12px;">${log.userMsg}</span></div>
            </c:when>
            <c:otherwise>
              <div class="msg-bubble user-msg">${log.userMsg}</div>
            </c:otherwise>
          </c:choose>
        </c:if>
        <c:if test="${not empty log.aiMsg}">
          <div class="msg-bubble ai-msg">${log.aiMsg}</div>
        </c:if>
      </c:forEach>

      <c:if test="${empty chatLogs}">
        <div class="msg-bubble ai-msg">
          안녕하세요! ${sNick}님. <br/>
          지금은 ${vo.aiName}(이)랑 대화 중이에요. 🦾
        </div>
      </c:if>
    </div>

    <div id="imagePreviewContainer" class="image-preview-container">
      <div style="position: relative; display: inline-block;">
        <img id="previewImg" class="preview-img" src="" alt="Preview">
        <button type="button" class="btn-remove-preview" onclick="removePreview()">×</button>
      </div>
      <span class="ms-2 small text-muted">이미지가 선택되었습니다.</span>
    </div>

    <div class="phone-footer">
      <button class="btn-gift" data-bs-toggle="modal" data-bs-target="#giftModal" style="background:transparent; border:none; font-size:24px; margin-right:5px;" title="선물하기">🎁</button>
      <label for="fileInput" style="cursor:pointer; font-size:24px; margin-right:5px; margin-top:3px;" title="사진 첨부">📎</label>
      <input type="file" id="fileInput" style="display:none;" accept="image/*" onchange="handleFileSelect(this)">
      <input type="text" id="msgInput" class="msg-input" placeholder="메시지 입력..." onkeypress="if(event.key === 'Enter') sendMsg()">
      <button class="btn-send" onclick="sendMsg()">&gt;</button>
    </div>
  </div>
</div>

<!-- 🎁 V2.0 선물하기 모달 -->
<div class="modal fade" id="giftModal" tabindex="-1">
  <div class="modal-dialog modal-sm modal-dialog-centered">
    <div class="modal-content" style="background:rgba(255,255,255,0.95); border-radius:20px;">
      <div class="modal-header border-0">
        <h5 class="modal-title fw-bold" style="color:#ff00cc;">🎁 AI에게 선물하기</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body text-center">
        <p class="text-muted small">선물을 주면 호감도가 오릅니다!<br/>(보유 포인트: <span id="modalPoint">${sVO.point}</span>P)</p>
        <div class="d-grid gap-2" style="max-height: 300px; overflow-y: auto;">
          <button class="btn btn-outline-secondary" onclick="buyGift('막대사탕', 50, 2)">🍭 막대사탕 (50P) <br/> <small>호감도 +2</small></button>
          <button class="btn btn-outline-warning" onclick="buyGift('커피', 100, 5)">☕ 커피 (100P) <br/> <small>호감도 +5</small></button>
          <button class="btn btn-outline-success" onclick="buyGift('케이크', 150, 8)">🍰 케이크 (150P) <br/> <small>호감도 +8</small></button>
          <button class="btn btn-outline-danger" onclick="buyGift('꽃다발', 200, 10)">💐 꽃다발 (200P) <br/> <small>호감도 +10</small></button>
          <button class="btn btn-outline-primary" onclick="buyGift('영화티켓', 250, 15)">🎟️ 영화티켓 (250P) <br/> <small>호감도 +15</small></button>
          <button class="btn btn-outline-info" onclick="buyGift('향수', 300, 20)">🧴 향수 (300P) <br/> <small>호감도 +20</small></button>
          <button class="btn btn-outline-secondary" onclick="buyGift('놀이공원티켓', 400, 30)">🎢 놀이공원티켓 (400P) <br/> <small>호감도 +30</small></button>
          <button class="btn btn-outline-dark" onclick="buyGift('명품가방', 500, 50)">👜 명품가방 (500P) <br/> <small>호감도 +50</small></button>
          <button class="btn btn-outline-primary" onclick="buyGift('최신스마트폰', 800, 80)">📱 최신스마트폰 (800P) <br/> <small>호감도 +80</small></button>
          <button class="btn btn-outline-danger" onclick="buyGift('스포츠카', 2000, 200)">🏎️ 스포츠카 (2000P) <br/> <small>호감도 +200</small></button>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  let currentChatCount = Number('${fn:length(chatLogs)}') || 0; 
  let currentTotalPoints = Number('${sVO.point == null ? 0 : sVO.point}') || 0;
  let nextTarget = (Math.floor(currentChatCount / 100) + 1) * 100;

  // 🎭 행동 묘사(**텍스트**) 변환 함수
  function formatActionText(text) {
    if(!text) return "";
    return text.replace(/\*\*(.*?)\*\*/g, '<span class="action-text">$1</span>');
  }

  window.onload = function() {
    // 🌅 배경화면 랜덤 표시 로직
    const bgImages = [
      '${ctp}/resources/images/bg_cafe.png',
      '${ctp}/resources/images/bg_kil.png',
      '${ctp}/resources/images/bg_living.png',
      '${ctp}/resources/images/bg_pak.png',
      '${ctp}/resources/images/bg_park.png'
    ];
    let randomBg = bgImages[Math.floor(Math.random() * bgImages.length)];
    document.body.style.backgroundImage = 'url(' + randomBg + ')';

    let myModal = new bootstrap.Modal(document.getElementById('warningModal'));
    myModal.show();

    document.getElementById("chatCount").innerText = currentChatCount;
    document.getElementById("targetCount").innerText = nextTarget;

    // 기존에 출력된 말풍선들 행동 묘사 포맷팅
    document.querySelectorAll('.msg-bubble').forEach(bubble => {
      bubble.innerHTML = formatActionText(bubble.innerHTML);
    });

    let chatView = document.getElementById("chatView");
    chatView.scrollTop = chatView.scrollHeight;
  };

  // 🖼️ 이미지 업로드 핸들러
  function handleFileSelect(input) {
    if (input.files && input.files[0]) {
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('previewImg').src = e.target.result;
        document.getElementById('imagePreviewContainer').style.display = 'block';
      };
      reader.readAsDataURL(input.files[0]);
    }
  }

  function removePreview() {
    document.getElementById('fileInput').value = "";
    document.getElementById('imagePreviewContainer').style.display = 'none';
  }

  function sendMsg() {
    let input = document.getElementById("msgInput");
    const fileInput = document.getElementById("fileInput");
    let hasFile = fileInput.files && fileInput.files.length > 0;
    
    if(input.value.trim() == "" && !hasFile) return;
    
    let chatView = document.getElementById("chatView");
    let content = input.value.trim(); 
    if(content == "" && hasFile) {
        content = "(사진 전송)";
    } 
    
    $.ajax({
        url: "${ctp}/ai/aiChatSave",
        type: "post",
        data: {
            aiIdx: "${vo.idx}",
            mid: "${sMid}",
            aiName: "${vo.aiName}", // 🚀 aiName 추가
            userMsg: content,
            isUser: 'Y'
        },
        success: function(res) {
          if(res == "1") {
            let formattedContent = formatActionText(content);
            let userHtml = '<div class="msg-bubble user-msg">' + formattedContent;
            
            // 이미지 미리보기가 있으면 채팅창에도 표시 🦾
            const fileInput = document.getElementById("fileInput");
            if (fileInput.files && fileInput.files[0]) {
              userHtml += '<br/><img src="' + document.getElementById('previewImg').src + '" style="max-width:100%; border-radius:10px; margin-top:5px;"/>';
            }
            userHtml += '</div>';
            
            chatView.innerHTML += userHtml;
            
            currentChatCount++;
            document.getElementById("chatCount").innerText = currentChatCount;

            if(currentChatCount > 0 && currentChatCount % 100 === 0) {
              currentTotalPoints += 100;
              document.getElementById("totalPoints").innerText = currentTotalPoints;
              document.getElementById("modalPoint").innerText = currentTotalPoints;
              nextTarget = currentChatCount + 100;
              document.getElementById("targetCount").innerText = nextTarget;
              
              Swal.fire({
                icon: 'success',
                title: '포인트 적립 완료! 🦾',
                text: '대화 ' + currentChatCount + '회를 달성하여 100포인트가 지급되었습니다.',
                confirmButtonColor: '#ffeb33',
                confirmButtonText: '확인'
              });
            }
            
            // 🤖 [연동] 사용자가 보낸 후 AI 대답 호출
            getAiResponse(content); 
            
            // 전송 후 이미지 미리보기 제거
            removePreview();
          } 
          else if(res == "stop") {
            Swal.fire({
              icon: 'error',
              title: '활동 정지 안내 🚨',
              text: '비속어 3회 사용이 감지되어 계정이 즉시 정지되었습니다.',
              confirmButtonColor: '#d33',
              confirmButtonText: '확인'
            }).then(() => {
              location.href = "${ctp}/member/memberLogout";
            });
          }
          else if(res.indexOf("warning") != -1) {
            let count = res.split(":")[1];
            Swal.fire({
              icon: 'warning',
              title: '비속어 사용 주의! ⚠️',
              text: '부적절한 언어가 감지되었습니다. 현재 누적 경고 ' + count + '회입니다. (3회 시 정지)',
              confirmButtonColor: '#ffeb33',
              confirmButtonText: '알겠습니다'
            });
          }
          
          input.value = "";
          chatView.scrollTop = chatView.scrollHeight;
        },
        error: function(xhr, status, error) {
          console.log("Error status: " + status);
          console.log("Error details: " + error);
          alert("메시지 저장 중 오류가 발생했습니다. (DB 연결이나 테이블 구조를 확인해주세요)");
        }
    });
  }

  // 🤖 AI 대답 처리 함수 (기존 코드 하단에 추가) 🦾
  function getAiResponse(userMessage) {
    let chatView = document.getElementById("chatView");
    let loadingHtml = '<div id="aiLoading" class="msg-bubble ai-msg"><div class="typing"><span></span><span></span><span></span></div></div>';
    chatView.innerHTML += loadingHtml;
    chatView.scrollTop = chatView.scrollHeight;

    let formData = new FormData();
    formData.append("aiIdx", "${vo.idx}");
    formData.append("aiName", "${vo.aiName}");
    formData.append("userTitle", "${sNick}");
    formData.append("persona", "${vo.persona}");
    formData.append("backstory", "${vo.backstory}");
    formData.append("userMessage", userMessage);
    
    const fileInput = document.getElementById("fileInput");
    if(fileInput.files && fileInput.files[0]) {
      formData.append("fName", fileInput.files[0]);
    }

    $.ajax({
      url: "${ctp}/ai/aiChat",
      type: "post",
      processData: false, // 🦾 FormData 필수 설정
      contentType: false, // 🦾 FormData 필수 설정
      data: formData,
      success: function(aiRes) {
        $("#aiLoading").remove();
        
        // JSON 파싱 (Gemini 응답 텍스트 추출)
        let cleanMsg = "";
        try {
          let data = typeof aiRes === 'string' ? JSON.parse(aiRes) : aiRes;
          if(data.candidates && data.candidates.length > 0) {
            cleanMsg = data.candidates[0].content.parts[0].text;
          } else if(data.error && data.error.message) {
            cleanMsg = "AI 응답 오류: " + data.error.message;
          } else {
            cleanMsg = "응답 형식을 알 수 없습니다.";
          }
        } catch(e) {
          cleanMsg = "응답 처리 중 오류가 발생했습니다.";
        }

        let formattedMsg = formatActionText(cleanMsg);
        let aiHtml = '<div class="msg-bubble ai-msg">' + formattedMsg + '</div>';
        chatView.innerHTML += aiHtml;
        chatView.scrollTop = chatView.scrollHeight;

        // AI 답변 DB 저장
        $.ajax({
          url: "${ctp}/ai/aiChatSave",
          type: "post",
          data: {
            aiIdx: "${vo.idx}",
            mid: "${sMid}",
            aiName: "${vo.aiName}",
            aiMsg: cleanMsg,
            isUser: 'N'
          }
        });
      },
      error: function(xhr, status, error) {
        $("#aiLoading").remove();
        console.log("Gemini Error: " + error);
        alert("AI 응답을 가져오는 중 오류가 발생했습니다. (API 키나 모델 설정을 확인해주세요)");
      }
    });
  }

  // 🎁 V2.0 선물하기 AJAX 로직
  function buyGift(giftName, price, affinityBoost) {
    $.ajax({
      url: "${ctp}/ai/aiGiftBuy",
      type: "post",
      data: {
        aiIdx: "${vo.idx}",
        price: price,
        affinityBoost: affinityBoost,
        giftName: giftName
      },
      success: function(res) {
        if(res == "limit_exceeded") {
          Swal.fire({icon: 'warning', title: '선물 제한', text: 'AI 한 명당 최대 5번까지만 선물을 줄 수 있습니다!'});
        } else if(res == "lack_point") {
          Swal.fire({icon: 'error', title: '포인트 부족', text: '포인트가 부족합니다.'});
        } else if(res == "success") {
          document.querySelector('#giftModal .btn-close').click();
          setTimeout(() => {
            Swal.fire({icon: 'success', title: '선물 성공! 🎁', text: giftName + '을(를) 선물했습니다!'});
          }, 300);
          
          // 점수 및 하트 갱신 (V2.0 강화 로직)
          let curPoint = parseInt($("#totalPoints").text());
          let newPoint = curPoint - parseInt(price);
          $("#totalPoints").text(newPoint);
          $("#modalPoint").text(newPoint); // 모달 안 포인트 동시 갱신
          currentTotalPoints = newPoint;
          
          let curAff = parseInt($("#affinityScore").text());
          let newAff = curAff + parseInt(affinityBoost);
          $("#affinityScore").text(newAff);


          // 화면에 시스템 메시지 띄우기
          let chatView = document.getElementById("chatView");
          let sysText = '시스템: 🎁 ' + giftName + '을(를) 선물했습니다. (호감도 +' + parseInt(affinityBoost) + ')';
          let sysHtml = '<div class="text-center my-1"><span class="badge" style="background:rgba(0,0,0,0.2); font-weight:normal; padding:5px 12px;">' + sysText + '</span></div>';
          chatView.innerHTML += sysHtml;
          chatView.scrollTop = chatView.scrollHeight;
          
          // DB에 시스템 메시지로 저장 (선물 내역 영구 보존)
          $.ajax({
              url: "${ctp}/ai/aiChatSave",
              type: "post",
              data: {
                  aiIdx: "${vo.idx}",
                  mid: "${sMid}",
                  aiName: "${vo.aiName}",
                  userMsg: sysText,
                  isUser: 'Y'
              }
          });
          
          // AI 리액션 유도
          getAiResponse("[시스템: 사용자가 " + giftName + "을(를) 선물했습니다. 매우 기뻐하며 사용자에게 감동적인 감사를 짧게 전하세요!]");
        }
      }
    });
  }

  // 📸 V2.0 실사 사진 요청 모의 로직 (사전 생성된 이미지 노출)
  function reqPhoto() {
    let curAff = parseInt($("#affinityScore").text());
    if (curAff < 1000) {
      Swal.fire({
        icon: 'warning',
        title: '호감도 부족! 💔',
        text: '사진을 요청하려면 호감도가 1000 이상이어야 합니다. 선물을 통해 호감도를 올려보세요!',
        confirmButtonColor: '#ffeb33',
        confirmButtonText: '알겠습니다'
      });
      return;
    }

    Swal.fire({
      icon: 'question',
      title: '사진 요청 📸',
      text: 'AI의 실사 사진을 요청하시겠습니까?',
      showCancelButton: true,
      confirmButtonText: '요청하기',
      cancelButtonText: '취소'
    }).then((result) => {
      if(result.isConfirmed) {
        let chatView = document.getElementById("chatView");
        let userHtml = '<div class="msg-bubble user-msg">너의 진짜 모습을 보고 싶어! 사진 찍어줘 📸</div>';
        chatView.innerHTML += userHtml;
        chatView.scrollTop = chatView.scrollHeight;
        
        // 가짜 딜레이 후 사진 응답
        setTimeout(function() {
          let photoHtml = '<div class="msg-bubble ai-msg">짜잔! 어때요? 마음에 드시나요? 💖<br><img src="${ctp}/resources/data/ai/images/${vo.aiImage}" alt="AI Photo" style="width:100%; border-radius:10px; margin-top:10px;"></div>';
          chatView.innerHTML += photoHtml;
          chatView.scrollTop = chatView.scrollHeight;
        }, 2000);
      }
    });
  }
</script>
</body>
</html>