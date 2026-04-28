<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>신고 및 문의 작성</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f4f5f7; font-family: 'Pretendard', sans-serif; }
    .board-header {
      background: linear-gradient(135deg, #111827, #1f2937);
      color: white;
      padding: 60px 0;
      border-bottom: 4px solid #dc2626;
      margin-bottom: 40px;
    }
    .input-card {
      background: #fff;
      border-radius: 8px;
      border: 1px solid #e5e7eb;
      box-shadow: 0 4px 6px rgba(0,0,0,0.05);
      padding: 40px;
      margin-bottom: 60px;
    }
    .form-label { color: #111827; font-weight: 700; font-size: 0.95rem; margin-bottom: 8px;}
    .form-control, .form-select {
      background-color: #f9fafb;
      border: 1px solid #d1d5db;
      border-radius: 6px;
      padding: 12px 15px;
      font-size: 1rem;
      color: #1f2937;
    }
    .form-control:focus, .form-select:focus {
      background-color: #fff;
      border-color: #9ca3af;
      box-shadow: 0 0 0 0.2rem rgba(156,163,175,0.25);
    }
    .btn-action { 
      border-radius: 6px; 
      font-weight: 600; 
      padding: 12px 35px; 
      transition: background-color 0.2s; 
      font-size: 1rem;
    }
    .btn-submit { background-color: #111827; border: none; color: white; }
    .btn-submit:hover { background-color: #374151; color: white; }
    .btn-cancel { background-color: #fff; border: 1px solid #d1d5db; color: #374151; }
    .btn-cancel:hover { background-color: #f3f4f6; color: #111827; }
    
    .alert-warning-custom {
      background-color: #fffbeb;
      border: 1px solid #fde68a;
      border-radius: 6px;
      color: #92400e;
      padding: 15px;
      font-size: 0.9rem;
      margin-bottom: 30px;
    }
  </style>
  <script>
    function fCheck() {
      let category = document.myform.category.value;
      let title = document.myform.title.value;
      let content = document.myform.content.value;
      
      if(title.trim() == "") {
        alert("제목을 정확히 입력해 주십시오.");
        document.myform.title.focus();
        return false;
      }
      
      if(content.trim() == "") {
        alert("상세 내용을 구체적으로 입력해 주십시오.");
        document.myform.content.focus();
        return false;
      }
      
      if(category == "제안") {
        document.myform.action = "${ctp}/suggestion/suggestionInput";
      }
      else {
        document.myform.action = "${ctp}/board/boardInput";
      }
      
      document.myform.submit();
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="board-header text-center">
  <h1 class="fw-bold mb-2"><i class="fa-solid fa-triangle-exclamation me-3" style="color: #ef4444;"></i>신고 및 문의 작성</h1>
  <p class="fs-6 text-white m-0" style="opacity: 0.8;">정확하고 구체적인 내용을 기재해 주시기 바랍니다.</p>
</div>

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8 input-card">
      <div class="text-center mb-4">
        <h3 class="fw-bold" style="color: #111827;">고객 보호 1:1 접수</h3>
      </div>
      
      <div class="alert-warning-custom mb-4">
        <i class="fa-solid fa-circle-info me-2"></i>허위 신고 및 소명은 이용약관에 따라 추가적인 제재를 받을 수 있습니다. 관리자는 접수된 내용을 검토 후 신속히 처리합니다.
      </div>

      <form name="myform" method="post">
        <div class="mb-4">
          <label class="form-label">분류 선택 <span class="text-danger">*</span></label>
          <select name="category" class="form-select">
            <option value="문의">🚨 불량 이용자 신고 및 이용제한 소명</option>
            <option value="제안">💡 서비스 개선 제안</option>
          </select>
        </div>
        
        <div class="mb-4">
          <label for="title" class="form-label">제목 <span class="text-danger">*</span></label>
          <input type="text" name="title" id="title" class="form-control" placeholder="신고 대상자 닉네임 또는 소명 사유를 간략히 적어주십시오." required />
        </div>
        
        <div class="mb-5">
          <label for="content" class="form-label">상세 내용 <span class="text-danger">*</span></label>
          <textarea rows="8" name="content" id="content" class="form-control" placeholder="발생 일시, 신고 대상자, 구체적인 위반 내용 또는 소명 사유를 상세히 기록해 주십시오. 
(증빙 가능한 내용은 구체적으로 기재 바랍니다.)" required></textarea>
        </div>
        
        <div class="d-flex justify-content-center gap-3 mt-4 pt-3" style="border-top: 1px solid #e5e7eb;">
          <button type="button" onclick="fCheck()" class="btn btn-submit btn-action px-5">제출하기</button>
          <button type="button" onclick="history.back();" class="btn btn-cancel btn-action px-5">취소</button>
        </div>
      </form>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>