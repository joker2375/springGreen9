<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>사용자 관리 | Sinterceptor.AI</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700;900&display=swap" rel="stylesheet">
  <style>
    body { background-color: #111827 !important; font-family: 'Noto Sans KR', sans-serif; color: #f3f4f6; }
    .admin-content { margin-top: 50px; margin-bottom: 50px; max-width: 1200px; }
    .admin-card { background: #1f2937; border-radius: 15px; border: 1px solid #374151; padding: 40px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
    .page-title { font-weight: 900; font-size: 1.8rem; letter-spacing: -0.5px; color: #fff; }
    
    .btn-back { background: transparent; color: #9ca3af; border: 1px solid #4b5563; border-radius: 8px; font-weight: 600; padding: 10px 20px; transition: all 0.3s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
    .btn-back:hover { background: #374151; color: #fff; border-color: #6b7280; }
    
    /* 사용자 목록도 가독성을 위해 화이트 톤 테이블 컨테이너 사용 */
    .table-container { background: #fff; border-radius: 10px; padding: 10px; margin-top: 20px; overflow: hidden; }
    .table { color: #000 !important; margin-bottom: 0; }
    .table thead { background: #f1f5f9 !important; color: #1e293b !important; font-weight: 800; }
    .table th { border-bottom: 2px solid #cbd5e1; }
    .table-hover tbody tr:hover { background: #f8fafc !important; }
    .table td, .table th { padding: 15px 10px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; background-color: transparent !important; }
    
    .level-badge { font-size: 0.85rem; padding: 5px 12px; border-radius: 20px; font-weight: 700; }
    
    .btn-sm { font-weight: 600; border-radius: 6px; padding: 5px 12px; }
    .me-1 { margin-right: 6px; }
  </style>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.10/dist/sweetalert2.min.css">
  <script>
    'use strict';
    
    function memberDelete(idx) {
      Swal.fire({
        title: '회원 영구 삭제',
        html: "정말로 이 회원을 DB에서 <b>영구 삭제</b>하시겠습니까?<br><span class='text-danger'>이 작업은 복구할 수 없습니다!</span>",
        icon: 'error',
        showCancelButton: true,
        confirmButtonColor: '#dc2626',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '영구 삭제',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          location.href = "${ctp}/admin/memberDelete?idx=" + idx;
        }
      });
    }

    function memberRestore(idx) {
      Swal.fire({
        title: '계정 복구',
        text: "이 회원의 탈퇴 신청을 취소하고 계정을 복구하시겠습니까?",
        icon: 'question',
        showCancelButton: true,
        confirmButtonColor: '#10b981',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '복구하기',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          location.href = "${ctp}/admin/memberRestore?idx=" + idx;
        }
      });
    }

    function memberUpdate(idx) {
      location.href = "${ctp}/admin/memberUpdate?idx=" + idx;
    }

    function memberPardon(idx) {
      Swal.fire({
        title: '정지 사면',
        text: "이 회원의 이용 정지 처분을 해제하시겠습니까?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#f59e0b',
        cancelButtonColor: '#4b5563',
        confirmButtonText: '사면하기',
        cancelButtonText: '취소',
        background: '#1f2937', color: '#fff'
      }).then((result) => {
        if (result.isConfirmed) {
          location.href = "${ctp}/admin/memberPardon?idx=" + idx;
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
      <h3 class="page-title m-0"><i class="fa-solid fa-users-gear text-danger me-2"></i> 전체 사용자 관리 시스템</h3>
      <a href="${ctp}/admin/adminMain" class="btn-back">
        <i class="fa-solid fa-arrow-left"></i> 대시보드
      </a>
    </div>

    <div class="table-container shadow">
      <div class="table-responsive">
        <table class="table table-hover align-middle text-center">
          <thead>
            <tr>
              <th>IDX</th>
              <th>아이디</th>
              <th>닉네임</th>
              <th>성명</th>
              <th>최종접속일</th>
              <th>계정 등급</th>
              <th>상태</th>
              <th>관리</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="vo" items="${vos}">
              <tr>
                <td class="fw-bold text-dark">${vo.idx}</td>
                <td class="fw-bold text-primary">${vo.mid}</td>
                <td class="text-dark">${vo.nickName}</td>
                <td class="text-dark">${vo.name}</td>
                <td class="text-secondary small">${vo.lastDate.substring(0,10)}</td>
                <td>
                  <c:if test="${vo.level == 0}"><span class="level-badge bg-danger text-white">최고관리자</span></c:if>
                  <c:if test="${vo.level == 1}"><span class="level-badge bg-primary text-white">일반회원</span></c:if>
                  <c:if test="${vo.level == 99}"><span class="level-badge bg-dark text-white">정지(경고누적)</span></c:if>
                </td>
                <td>
                  <c:if test="${vo.userDel == 'OK'}"><span class="text-danger fw-bold"><i class="fa-solid fa-user-slash"></i> 탈퇴신청</span></c:if>
                  <c:if test="${vo.userDel != 'OK' && vo.level != 99}"><span class="text-success fw-bold"><i class="fa-solid fa-user-check"></i> 정상</span></c:if>
                  <c:if test="${vo.userDel != 'OK' && vo.level == 99}"><span class="text-secondary fw-bold"><i class="fa-solid fa-ban"></i> 이용정지</span></c:if>
                </td>
                <td>
                  <button onclick="memberUpdate(${vo.idx})" class="btn btn-outline-primary btn-sm me-1"><i class="fa-solid fa-pen"></i> 수정</button>

                  <c:if test="${vo.userDel == 'OK'}">
                    <button onclick="memberRestore(${vo.idx})" class="btn btn-success btn-sm me-1"><i class="fa-solid fa-rotate-left"></i> 복구</button>
                  </c:if>
                  
                  <c:if test="${vo.level == 99}">
                    <button onclick="memberPardon(${vo.idx})" class="btn btn-warning btn-sm me-1 text-dark"><i class="fa-solid fa-gavel"></i> 사면</button>
                  </c:if>

                  <button onclick="memberDelete(${vo.idx})" class="btn btn-outline-danger btn-sm"><i class="fa-solid fa-trash"></i> 삭제</button>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>