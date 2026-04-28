<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sinterceptor.AI | 관리자 센터</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&family=Noto+Sans+KR:wght@400;500;700&display=swap" rel="stylesheet">
  
  <style>
    :root {
      /* 다크 테마 컬러 스킴 */
      --bg-color: #0f172a;           /* 깊은 배경색 */
      --panel-bg: #1e293b;           /* 카드 및 패널 배경 */
      --primary-blue: #38bdf8;       /* 강조색 (스카이 블루) */
      --text-main: #f1f5f9;          /* 메인 글꼴색 */
      --text-muted: #94a3b8;         /* 보조 글꼴색 */
      --border-color: #334155;       /* 경계선 색상 */
      --accent-pink: #ff00cc;        /* 포인트 핑크 */
    }

    body {
      background-color: var(--bg-color);
      background-image: radial-gradient(circle at 50% 0%, #1e293b 0%, #0f172a 100%);
      color: var(--text-main);
      font-family: 'Noto Sans KR', sans-serif;
      letter-spacing: -0.5px;
      min-height: 100vh;
    }

    .admin-content {
      padding-top: 40px;
      padding-bottom: 60px;
    }

    .admin-header {
      margin-bottom: 30px;
    }

    .admin-title {
      font-weight: 800;
      font-size: 2.2rem;
      color: #ffffff;
      text-shadow: 0 0 15px rgba(56, 189, 248, 0.2);
    }

    .admin-btn-group {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
    }
    
    .btn-admin-action {
      background-color: rgba(255, 255, 255, 0.05);
      border: 1px solid var(--border-color);
      color: var(--text-main);
      padding: 10px 20px;
      border-radius: 8px;
      font-weight: 500;
      font-size: 0.95rem;
      transition: all 0.3s ease;
      text-decoration: none;
      backdrop-filter: blur(5px);
    }

    .btn-admin-action:hover {
      background-color: rgba(56, 189, 248, 0.1);
      border-color: var(--primary-blue);
      transform: translateY(-2px);
      color: var(--primary-blue);
    }

    .btn-admin-action i {
      color: var(--primary-blue);
      margin-right: 8px;
    }

    .btn-gift {
      border-color: #ffbd03;
    }
    .btn-gift i {
      color: #ffbd03;
    }

    .stat-card {
      background-color: var(--panel-bg);
      border: 1px solid var(--border-color);
      border-radius: 16px;
      padding: 25px;
      height: 100%;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
      transition: transform 0.3s ease;
    }
    
    .stat-card:hover {
      transform: translateY(-5px);
      border-color: var(--primary-blue);
    }

    .stat-label {
      font-size: 0.85rem;
      color: var(--text-muted);
      font-weight: 600;
      text-transform: uppercase;
      margin-bottom: 10px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .stat-value {
      font-size: 2.2rem;
      font-weight: 800;
      font-family: 'Inter', sans-serif;
      color: #ffffff;
    }

    .stat-change {
      font-size: 0.85rem;
      margin-top: 5px;
    }

    .activity-card {
      background-color: var(--panel-bg);
      border: 1px solid var(--border-color);
      border-radius: 16px;
      padding: 20px;
      margin-top: 30px;
      height: 100%;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
    
    .log-item {
      display: flex;
      justify-content: space-between;
      padding: 12px 0;
      border-bottom: 1px solid rgba(255, 255, 255, 0.05);
      font-size: 0.9rem;
      color: #cbd5e1;
    }
    .log-item:last-child { border-bottom: none; }
    .log-tag {
      font-size: 0.7rem;
      padding: 2px 8px;
      border-radius: 4px;
      font-weight: bold;
      margin-right: 8px;
      display: inline-block;
      min-width: 60px;
      text-align: center;
    }

    .inquiry-item:hover {
      background-color: rgba(255, 255, 255, 0.03);
      cursor: pointer;
    }

    hr {
      border-color: var(--border-color);
      opacity: 0.5;
    }

    /* 스크롤바 커스텀 (다크모드용) */
    ::-webkit-scrollbar { width: 8px; }
    ::-webkit-scrollbar-track { background: var(--bg-color); }
    ::-webkit-scrollbar-thumb { background: var(--border-color); border-radius: 10px; }
    ::-webkit-scrollbar-thumb:hover { background: var(--text-muted); }
  </style>
</head>
<body>

<jsp:include page="/WEB-INF/views/include/nav.jsp" />

<div class="container admin-content">
  <div class="row admin-header align-items-center">
    <div class="col-md-5">
      <h1 class="admin-title">관리자 대시보드</h1>
      <p class="text-muted m-0">Sinterceptor.AI 시스템의 핵심 데이터를 관리합니다.</p>
    </div>
    <div class="col-md-7 text-md-end mt-3 mt-md-0 admin-btn-group justify-content-md-end">
        <a href="${ctp}/" class="btn-admin-action">
            <i class="fa-solid fa-arrow-left"></i> 홈
        </a>
        <a href="${ctp}/admin/adminShopInput" class="btn-admin-action btn-gift">
            <i class="fa-solid fa-plus-circle"></i> 상품 등록
        </a>
        <a href="${ctp}/admin/adminShopList" class="btn-admin-action btn-gift">
            <i class="fa-solid fa-gifts"></i> 상품 관리
        </a>
        <a href="${ctp}/admin/memberList" class="btn-admin-action">
            <i class="fa-solid fa-user-gear"></i> 사용자 관리
        </a>
        <a href="${ctp}/admin/aiLog" class="btn-admin-action">
            <i class="fa-solid fa-robot"></i> AI 로그
        </a>
        <a href="${ctp}/admin/badWordList" class="btn-admin-action btn-gift" style="border-color:var(--accent-pink); color:var(--accent-pink);">
            <i class="fa-solid fa-ban"></i> 금지어 관리
        </a>
    </div>
  </div>
  
  <hr style="margin-bottom: 40px;"/>

  <div class="row mb-4">
    <div class="col-12">
      <div class="stat-card">
        <h5 class="mb-3 fw-bold" style="color: #fff;"><i class="fa-solid fa-chart-line text-primary"></i> 최근 7일 접속 및 이용자 추이</h5>
        <canvas id="myChart" height="80"></canvas>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <div class="col-md-3">
      <div class="stat-card">
        <div class="stat-label">
            <span>전체 사용자</span>
            <i class="fa-solid fa-users text-primary"></i>
        </div>
        <div class="stat-value">1,240</div>
        <div class="stat-change text-success">
            <i class="fa-solid fa-arrow-up-right-dots"></i> 신규 5명 (오늘)
        </div>
      </div>
    </div>
    
    <div class="col-md-3">
      <div class="stat-card">
        <div class="stat-label">
            <span>오늘의 AI 호출</span>
            <i class="fa-solid fa-bolt text-warning"></i>
        </div>
        <div class="stat-value">842</div>
        <div class="stat-change text-muted">전일 대비 12% 증가</div>
      </div>
    </div>

    <div class="col-md-3">
      <div class="stat-card">
        <div class="stat-label">
            <span>상점 상품 수</span>
            <i class="fa-solid fa-store" style="color:#ffbd03;"></i>
        </div>
        <div class="stat-value">24</div>
        <div class="stat-change text-muted">판매 중인 기프티콘</div>
      </div>
    </div>
    
    <div class="col-md-3">
      <div class="stat-card">
        <div class="stat-label">
            <span>시스템 상태</span>
            <i class="fa-solid fa-circle-check text-success"></i>
        </div>
        <div class="stat-value text-success" style="font-size:1.8rem; padding-top:10px;">OPERATIONAL</div>
        <div class="stat-change text-muted"><small>Uptime: 99.9%</small></div>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <div class="col-lg-7">
      <div class="activity-card">
        <h5 class="mb-4" style="font-weight:700; color: #fff;">
          <i class="fa-solid fa-wave-square text-primary me-2"></i> 실시간 시스템 로그 (최근 6건)
          <small id="sync-status" class="ms-2 text-muted" style="font-size: 0.7rem; font-weight: 400;">
            <i class="fa-solid fa-sync fa-spin"></i> 연결 중...
          </small>
        </h5>
        
        <div id="realtime-log-container">
          <div class="text-center py-4 text-muted">로그 데이터를 불러오는 중입니다...</div>
        </div>

        <div class="text-center mt-4">
          <a href="${ctp}/admin/systemLog" class="text-decoration-none text-muted small">전체 로그 보러가기 <i class="fa-solid fa-chevron-right"></i></a>
        </div>
      </div>
    </div>

    <div class="col-lg-5">
      <div class="activity-card border-top border-4 border-danger">
        <h5 class="mb-4" style="font-weight:700; color: #fff;">
          <i class="fa-solid fa-circle-exclamation text-danger me-2"></i> 최신 1:1 문의 현황
          <span class="badge bg-danger rounded-pill ms-2" style="font-size: 0.7rem;">HOT</span>
        </h5>
        
        <div class="inquiry-container" id="realtime-inquiry-container">
          <div class="text-center py-5 text-muted">문의 데이터를 불러오는 중...</div>
        </div>

        <div class="text-center mt-4">
          <a href="${ctp}/admin/adminBoardList" class="text-decoration-none text-muted small">전체 문의 관리 <i class="fa-solid fa-chevron-right"></i></a>
        </div>
      </div>
    </div>
  </div>

</div>

<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
  $(document).ready(function() {
    // 최초 실행
    fetchRealTimeLogs();
    fetchRealTimeInquiries();
    
    // 3초마다 반복 실행
    setInterval(fetchRealTimeLogs, 3000);
    setInterval(fetchRealTimeInquiries, 3000);

    // Chart.js 렌더링
    const ctx = document.getElementById('myChart').getContext('2d');
    const myChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['6일전', '5일전', '4일전', '3일전', '2일전', '어제', '오늘'],
            datasets: [{
                label: '신규 가입자 (명)',
                data: [12, 19, 15, 25, 22, 30, 45],
                borderColor: '#ff00cc',
                backgroundColor: 'rgba(255, 0, 204, 0.1)',
                borderWidth: 3,
                tension: 0.4,
                fill: true
            },
            {
                label: 'AI 대화 횟수 (회)',
                data: [150, 230, 180, 310, 290, 420, 580],
                borderColor: '#38bdf8',
                backgroundColor: 'rgba(56, 189, 248, 0.1)',
                borderWidth: 3,
                tension: 0.4,
                fill: true
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { 
                  position: 'top',
                  labels: { color: '#94a3b8', font: { size: 12 } }
                },
            },
            scales: {
                y: { 
                  beginAtZero: true,
                  grid: { color: 'rgba(255, 255, 255, 0.05)' },
                  ticks: { color: '#94a3b8' }
                },
                x: {
                  grid: { display: false },
                  ticks: { color: '#94a3b8' }
                }
            }
        }
    });
  });

  // 1. 실시간 시스템 로그 업데이트 (기존 로직 유지)
  function fetchRealTimeLogs() {
    $.ajax({
      url: "${ctp}/admin/sysLogList",
      type: "get",
      cache: false,
      success: function(res) {
        $("#sync-status").html('<i class="fa-solid fa-check-circle text-success"></i> 실시간 연결됨');
        if(res && res.length > 0) {
          let logHtml = "";
          let showCount = Math.min(res.length, 6);
          for(let i=0; i<showCount; i++) {
            let log = res[i];
            let tagClass = getTagClass(log.category);
            logHtml += '<div class="log-item">' +
                       '  <div>' +
                       '    <span class="log-tag ' + tagClass + '">' + log.category.toUpperCase() + '</span> ' +
                       '    <span class="fw-bold" style="color:#fff;">' + log.mid + '</span>님이 ' + log.content +
                       '  </div>' +
                       '  <div class="text-muted">' + timeSince(log.log_date) + '</div>' +
                       '</div>';
          }
          $("#realtime-log-container").html(logHtml);
        }
      },
      error: function() {
        $("#sync-status").html('<i class="fa-solid fa-triangle-exclamation text-danger"></i> 연결 끊김');
      }
    });
  }

  // 2. 실시간 문의 현황 업데이트 (기존 로직 유지)
  function fetchRealTimeInquiries() {
    $.ajax({
      url: "${ctp}/admin/recentInquiryList",
      type: "get",
      cache: false,
      success: function(res) {
        if(res && res.length > 0) {
          let inquiryHtml = "";
          for(let i=0; i<res.length; i++) {
            let vo = res[i];
            let dateVal = vo.wDate || vo.wdate || ""; 
            let dateDisplay = dateVal.length >= 16 ? dateVal.substring(5, 16) : dateVal;
            
            inquiryHtml += '<div class="log-item inquiry-item" onclick="location.href=\'${ctp}/board/boardContent?idx=' + vo.idx + '\';">' +
                           '  <div class="text-truncate" style="max-width: 250px;">' +
                           '    <span class="badge bg-danger me-2">문의</span> ' +
                           '    <span class="fw-bold" style="color:#fff;">' + vo.title + '</span>' +
                           '  </div>' +
                           '  <div class="text-muted small text-end">' +
                           '    <div>' + vo.mid + '</div>' +
                           '    <div style="font-size: 0.75rem;">' + dateDisplay + '</div>' +
                           '  </div>' +
                           '</div>';
          }
          $("#realtime-inquiry-container").html(inquiryHtml);
        } else {
          $("#realtime-inquiry-container").html('<div class="text-center py-5 text-muted"><p>새로운 문의가 없습니다.</p></div>');
        }
      }
    });
  }

  // 로그 태그 색상 결정
  function getTagClass(category) {
    if(!category) return 'bg-secondary text-white';
    switch(category.toLowerCase()) {
      case 'shop': return 'bg-warning text-dark';
      case 'gift': return 'bg-warning text-dark';
      case 'ai': return 'bg-info text-white';
      case 'member': return 'bg-success text-white';
      case 'login': return 'bg-primary text-white';
      case 'refund': return 'bg-danger text-white';
      default: return 'bg-secondary text-white';
    }
  }

  // 시간 경과 표시 함수
  function timeSince(dateStr) {
    if(!dateStr) return "";
    let date = new Date(dateStr);
    let seconds = Math.floor((new Date() - date) / 1000);
    if (seconds < 60) return "방금 전";
    let interval = seconds / 3600;
    if (interval >= 24) return dateStr.substring(5, 16);
    if (interval >= 1) return Math.floor(interval) + "시간 전";
    interval = seconds / 60;
    if (interval >= 1) return Math.floor(interval) + "분 전";
    return "방금 전";
  }
</script>

</body>
</html>