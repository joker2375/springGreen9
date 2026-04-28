<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>금지어 관리 | Sinterceptor.AI</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 900px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    
    .alert-strict { background: rgba(220, 38, 38, 0.05); border-left: 4px solid #dc2626; color: #fca5a5; border-radius: 6px; padding: 18px 25px; font-size: 0.95rem; }
    .alert-strict strong { color: #f87171; font-weight: 700; }
    
    .input-group .form-control { background-color: #374151; border: 1px solid #4b5563; color: #fff; border-radius: 8px 0 0 8px; padding: 14px 20px; font-size: 1rem; }
    .input-group .form-control:focus { background-color: #4b5563; border-color: #dc2626; box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.2); color: #fff; outline: none; }
    .input-group .form-control::placeholder { color: #9ca3af; }
    .input-group .btn-danger { border-radius: 0 8px 8px 0; font-weight: 700; background: #dc2626; border: none; padding: 0 30px; font-size: 1rem; transition: all 0.3s; }
    .input-group .btn-danger:hover { background: #b91c1c; }
    
    .word-badge { font-size: 0.95rem; padding: 8px 18px; border-radius: 30px; background-color: rgba(220, 38, 38, 0.1); color: #ef4444; margin: 6px 6px 6px 0; display: inline-flex; align-items: center; border: 1px solid rgba(220, 38, 38, 0.2); transition: all 0.2s; font-weight: 500; }
    .word-badge:hover { background-color: rgba(220, 38, 38, 0.15); transform: translateY(-2px); box-shadow: 0 4px 12px rgba(220, 38, 38, 0.15); border-color: rgba(220, 38, 38, 0.4); }
    .btn-remove { background: transparent; border: none; color: #fca5a5; margin-left: 12px; cursor: pointer; padding: 0; display: flex; align-items: center; transition: color 0.2s; font-size: 0.9rem; }
    .btn-remove:hover { color: #fff; }
    
    .btn-back { background: transparent; color: #9ca3af; border: 1px solid #4b5563; border-radius: 8px; font-weight: 600; padding: 10px 20px; transition: all 0.3s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
    .btn-back:hover { background: #374151; color: #fff; border-color: #6b7280; }
    
    hr.admin-divider { border-top: 1px solid #374151; margin: 40px 0; opacity: 1; }
    
    .section-title { font-size: 1.1rem; font-weight: 700; color: #d1d5db; margin-bottom: 20px; }
    .empty-msg { background: rgba(255,255,255,0.02); border: 1px dashed #4b5563; border-radius: 8px; padding: 30px; text-align: center; color: #9ca3af; }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script>
    function addWord() {
      let word = $("#newWord").val();
      if(word.trim() == "") {
        Swal.fire({icon: 'warning', title: '입력 오류', text: '금지어를 입력하세요.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
        $("#newWord").focus();
        return;
      }
      
      $.ajax({
        type: "post",
        url: "${ctp}/admin/badWordInput",
        data: {word: word},
        success: function(res) {
          if(res == "1") {
            Swal.fire({
              icon: 'success', title: '등록 완료', html: "<b>'" + word + "'</b> 금지어가 시스템에 등록되었습니다.", 
              background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'
            }).then(() => location.reload());
          }
        },
        error: function() {
          Swal.fire({icon: 'error', title: '서버 오류', text: '데이터 전송에 실패했습니다.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
        }
      });
    }

    function removeWord(idx, word) {
      Swal.fire({
        title: '금지어 삭제',
        html: "<b>'" + word + "'</b> 금지어를 해제하시겠습니까?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#dc2626',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '삭제',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          $.ajax({
            type: "post",
            url: "${ctp}/admin/badWordDelete",
            data: { idx: idx, word: word },
            success: function(res) {
              if(res == "1") {
                Swal.fire({icon: 'success', title: '삭제 완료', text: '금지어가 해제되었습니다.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'})
                .then(() => location.reload());
              }
            },
            error: function() {
              Swal.fire({icon: 'error', title: '서버 오류', text: '데이터 전송에 실패했습니다.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
            }
          });
        }
      });
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container admin-content">
  <div class="admin-card">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="page-title m-0"><i class="fa-solid fa-ban text-danger me-2"></i> 금지어 통제 시스템</h3>
      <a href="${ctp}/admin/adminMain" class="btn-back">
        <i class="fa-solid fa-arrow-left"></i> 대시보드
      </a>
    </div>

    <div class="alert-strict mb-4">
      <i class="fa-solid fa-triangle-exclamation me-2"></i> 금지어를 사용한 일반 유저는 <strong>경고가 1회 누적</strong>되며, 누적 3회 시 <strong>자동으로 이용 정지(Level 99)</strong> 처리됩니다.
    </div>

    <div class="input-group mb-2">
      <input type="text" id="newWord" class="form-control" placeholder="차단할 비속어 또는 단어를 입력하세요..." onkeypress="if(event.keyCode==13) addWord()">
      <button class="btn btn-danger" type="button" onclick="addWord()"><i class="fa-solid fa-plus me-1"></i> 등록하기</button>
    </div>

    <hr class="admin-divider" />

    <h5 class="section-title"><i class="fa-solid fa-list-ul me-2"></i> 현재 차단된 단어 목록</h5>
    <div id="wordContainer">
      <c:forEach var="vo" items="${vos}">
        <span class="word-badge">
          ${vo.word} 
          <button class="btn-remove" onclick="removeWord(${vo.idx}, '${vo.word}')" title="삭제">
            <i class="fa-solid fa-xmark"></i>
          </button>
        </span>
      </c:forEach>
      <c:if test="${empty vos}">
        <div class="empty-msg">
          <i class="fa-solid fa-shield-halved mb-2 fs-4 text-secondary"></i><br/>
          현재 시스템에 등록된 금지어가 없습니다.
        </div>
      </c:if>
    </div>
    
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>
