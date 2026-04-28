<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>회원 정보 관리 | Sinterceptor.AI</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 800px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    
    .form-label { color: #d1d5db; font-weight: 700; margin-bottom: 8px; }
    .form-control, .form-select { background-color: #374151; border: 1px solid #4b5563; color: #fff; border-radius: 8px; padding: 12px 15px; }
    .form-control:focus, .form-select:focus { background-color: #4b5563; border-color: #dc2626; box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.2); color: #fff; outline: none; }
    .form-control[readonly] { background-color: rgba(0,0,0,0.2) !important; color: #9ca3af; cursor: not-allowed; border-color: #374151; }
    
    .btn-back { background: transparent; color: #9ca3af; border: 1px solid #4b5563; border-radius: 8px; font-weight: 600; padding: 10px 20px; transition: all 0.3s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
    .btn-back:hover { background: #374151; color: #fff; border-color: #6b7280; }
    
    .btn-save { background-color: #dc2626; border: none; color: #fff; font-weight: 700; padding: 12px 30px; border-radius: 8px; transition: all 0.3s; }
    .btn-save:hover { background-color: #b91c1c; }
    
    .text-danger-custom { color: #fca5a5; font-size: 0.9rem; margin-top: 8px; display: block; }
    hr.admin-divider { border-top: 1px solid #374151; margin: 30px 0; opacity: 1; }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script>
    'use strict';
    
    function fCheck() {
    	let nickName = document.myform.nickName.value;
    	let name = document.myform.name.value;
    	
    	if(nickName.trim() == "") {
        Swal.fire({icon: 'warning', title: '입력 누락', text: '닉네임을 입력하세요.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
    		document.myform.nickName.focus();
    		return false;
    	}
    	if(name.trim() == "") {
        Swal.fire({icon: 'warning', title: '입력 누락', text: '성명을 입력하세요.', background: '#1f2937', color: '#fff', confirmButtonColor: '#dc2626'});
    		document.myform.name.focus();
    		return false;
    	}
    	
      Swal.fire({
        title: '회원 정보 수정',
        text: "수정된 내용을 시스템에 반영하시겠습니까?",
        icon: 'question',
        showCancelButton: true,
        confirmButtonColor: '#dc2626',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '반영',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          document.myform.submit();
        }
      });
    }
  </script>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container admin-content">
  <div class="row justify-content-center">
    <div class="col-md-9">
      <div class="admin-card">
        <h3 class="page-title mb-4"><i class="fa-solid fa-user-pen text-danger me-2"></i> 회원 정보 강제 수정</h3>
        <hr class="admin-divider" />
        
        <form name="myform" method="post" action="${ctp}/admin/memberUpdate">
          <div class="mb-4">
            <label class="form-label">고유 식별번호 (IDX)</label>
            <input type="text" name="idx" value="${vo.idx}" class="form-control" readonly />
            <span class="text-secondary small mt-1 d-block">시스템 자동 채번 번호 (수정 불가)</span>
          </div>
          
          <div class="mb-4">
            <label class="form-label">계정 아이디</label>
            <input type="text" name="mid" value="${vo.mid}" class="form-control" readonly />
          </div>

          <div class="mb-4">
            <label class="form-label">닉네임</label>
            <input type="text" name="nickName" value="${vo.nickName}" class="form-control" />
          </div>

          <div class="mb-4">
            <label class="form-label">성명</label>
            <input type="text" name="name" value="${vo.name}" class="form-control" />
          </div>

          <div class="mb-4">
            <label class="form-label">상태 제어 (탈퇴/정지 관리)</label>
            <select name="userDel" class="form-select">
              <option value="NO" ${vo.userDel != 'OK' ? 'selected' : ''}>정상 활동 (NO)</option>
              <option value="OK" ${vo.userDel == 'OK' ? 'selected' : ''}>접근 차단 / 탈퇴 (OK)</option>
            </select>
            <span class="text-danger-custom"><i class="fa-solid fa-triangle-exclamation"></i> '정상 활동'으로 강제 복구 시 해당 유저의 로그인 제한이 즉시 해제됩니다.</span>
          </div>

          <hr class="admin-divider" />

          <div class="mt-4 d-flex justify-content-between align-items-center">
            <a href="${ctp}/admin/memberList" class="btn-back">
              <i class="fa-solid fa-list"></i> 전체 회원 목록
            </a>
            <button type="button" class="btn-save" onclick="fCheck()">
              <i class="fa-solid fa-check"></i> 변경사항 저장
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>