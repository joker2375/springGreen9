<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 시스템 로그 상세</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <style>
    /* 미니의 다크 테마 배경 🌌 */
    body { background-color: #040814; color: #e0e6ed; }
    
    .container { 
      background: rgba(255, 255, 255, 0.02); 
      border-radius: 15px; 
      padding: 30px; 
      border: 1px solid rgba(0, 242, 254, 0.1);
      margin-top: 50px;
    }
    
    /* 🚀 [핵심 수정] 스크롤 구역 - 강제 스크롤 및 배경 고정 */
    .log-scroll-area {
      height: 500px;           /* 👈 박스 높이 고정 */
      overflow-y: scroll !important; /* 👈 데이터가 적어도 스크롤바 자리를 똬악 만듦! */
      border: 2px solid #00f2fe;     /* 형광 테두리 */
      border-radius: 10px;
      background-color: #0d1117;     /* 내부 배경 어둡게 고정 */
      padding: 5px;
    }

    /* 🚀 부트스트랩 흰색 배경 강제 제거 및 투명화 */
    .table { 
      color: #e0e6ed !important; 
      background-color: transparent !important; 
      margin-bottom: 0; 
    }
    
    .table td, .table th { 
      background-color: transparent !important; 
      border-color: rgba(255, 255, 255, 0.1) !important;
      color: #e0e6ed !important;
    }

    /* 🧙 제목줄 상단 고정 (Sticky Header) */
    .table thead th { 
      position: sticky; 
      top: 0; 
      background-color: #111 !important; 
      z-index: 20; 
      border-bottom: 2px solid #00f2fe !important;
    }

    /* 🎨 형광 민트색 스크롤바 디자인 (크롬/엣지/웨일 전용) */
    .log-scroll-area::-webkit-scrollbar {
      width: 12px;
    }
    .log-scroll-area::-webkit-scrollbar-track {
      background: #040814;
    }
    .log-scroll-area::-webkit-scrollbar-thumb {
      background: #00f2fe !important; /* 👈 안 보일 수 없는 형광 민트색! */
      border-radius: 10px;
      border: 2px solid #040814;
    }

    .badge-cate { min-width: 70px; font-weight: bold; }
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container">
  <h2 class="text-center mb-4"><i class="fa-solid fa-microchip text-info"></i> SYSTEM LOG MONITOR</h2>
  <hr class="border-secondary">
  
  <div class="log-scroll-area">
    <table class="table table-hover text-center align-middle">
      <thead class="table-dark">
        <tr>
          <th>번호</th>
          <th>분류</th>
          <th>유형</th>
          <th>수행자</th>
          <th class="text-start">상세 내용</th>
          <th>기록일시</th>
        </tr>
      </thead>
      <tbody id="logDisplay">
        <tr><td colspan="6" class="py-5 text-secondary">데이터 동기화 중...</td></tr>
      </tbody>
    </table>
  </div>
</div>

<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  $(function() {
    fetchLogs();
    setInterval(fetchLogs, 3000);
  });

  function fetchLogs() {
    $.ajax({
      url: "${ctp}/admin/sysLogList",
      type: "get",
      cache: false, // 🦾 캐시 방지 추가
      success: function(vos) {
        let str = '';
        if(!vos || vos.length == 0) {
          str = '<tr><td colspan="6" class="py-5">기록이 없습니다.</td></tr>';
        } else {
          for(let i=0; i<vos.length; i++) {
            let category = vos[i].category.toUpperCase();
            let badgeStyle = getBadgeStyle(category);

            str += '<tr>';
            str += '<td>' + vos[i].idx + '</td>';
            str += '<td><span class="badge ' + badgeStyle + ' badge-cate">' + category + '</span></td>';
            str += '<td>' + vos[i].activity_type + '</td>';
            str += '<td>' + vos[i].mid + '</td>';
            str += '<td class="text-start">' + vos[i].content + '</td>';
            str += '<td class="text-secondary small">' + vos[i].log_date + '</td>';
            str += '</tr>';
          }
        }
        $("#logDisplay").html(str);
      }
    });
  }

  function getBadgeStyle(category) {
    switch(category) {
      case 'AI': return 'bg-info text-dark';
      case 'SHOP': return 'bg-warning text-dark';
      case 'MEMBER': return 'bg-success text-white';
      case 'LOGIN': return 'bg-primary text-white';
      default: return 'bg-secondary text-white';
    }
  }
</script>
</body>
</html>