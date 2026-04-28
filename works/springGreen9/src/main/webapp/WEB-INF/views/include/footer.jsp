<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>

<style>
  .footer-section {
    background-color: rgba(0, 0, 0, 0.3);
    border-top: 1px solid rgba(0, 242, 254, 0.1);
    padding: 60px 0 30px 0;
    margin-top: 100px;
    color: #aaaaaa;
  }
  .footer-logo {
    font-family: 'Poppins', sans-serif;
    font-size: 1.5rem;
    font-weight: 800;
    color: #fff;
    margin-bottom: 20px;
  }
  .footer-logo span { color: #00f2fe; }
  
  .footer-title {
    color: #fff;
    font-weight: 700;
    margin-bottom: 20px;
    font-size: 1.1rem;
  }
  .footer-links { list-style: none; padding: 0; }
  .footer-links li { margin-bottom: 10px; }
  .footer-links a { 
    color: #888; 
    text-decoration: none; 
    transition: 0.3s; 
    font-size: 0.9rem;
  }
  .footer-links a:hover { color: #00f2fe; padding-left: 5px; }
  
  .social-icons a {
    display: inline-block;
    width: 35px;
    height: 35px;
    background: rgba(255,255,255,0.05);
    border-radius: 50%;
    text-align: center;
    line-height: 35px;
    color: #fff;
    margin-right: 10px;
    transition: 0.3s;
  }
  .social-icons a:hover { background: #00f2fe; color: #000; transform: translateY(-3px); }
  
  .copyright {
    border-top: 1px solid rgba(255,255,255,0.05);
    padding-top: 30px;
    margin-top: 50px;
    font-size: 0.85rem;
    text-align: center;
  }
</style>

<footer class="footer-section">
  <div class="container">
    <div class="row">
      <div class="col-lg-4 mb-4">
        <div class="footer-logo">Sinterceptor<span>.</span>AI</div>
        <p>당신의 목소리에 귀를 기울이는 인공지능 친구.<br/>혼자 고민하지 마세요. 우리가 여기 있습니다.</p>
        <div class="social-icons mt-4">
					<div class="social-icons mt-4">
					  <a href="https://www.facebook.com" target="_blank"><i class="fa fa-facebook"></i></a>
					  <a href="https://www.instagram.com" target="_blank"><i class="fa fa-instagram"></i></a>
					  <a href="https://www.youtube.com" target="_blank"><i class="fa fa-youtube-play"></i></a>
						<a href="https://www.naver.com" target="_blank" title="네이버" style="font-family: sans-serif; font-weight: 900; font-size: 0.9rem;">N</a> 
					  <a href="https://www.daum.net" target="_blank" title="다음" style="font-family: sans-serif; font-weight: 900; font-size: 0.9rem;">D</a>
					</div>
        </div>
      </div>
      
      <div class="col-lg-4 col-md-6 mb-4">
        <h5 class="footer-title">Quick Links</h5>
        <ul class="footer-links">
          <li><a href="${ctp}/">홈으로 이동</a></li>
          <li><a href="${ctp}/member/memberJoin">회원가입</a></li>
          <li><a href="${ctp}/member/memberLogin">로그인</a></li>
          <li><a href="${ctp}/review/privacy">개인정보처리방침</a></li>
        </ul>
      </div>
      
      <div class="col-lg-4 col-md-6 mb-4">
        <h5 class="footer-title">Contact Us</h5>
        <p><i class="fa fa-envelope me-2"></i> jokol2375@naver.com</p>
        <p><i class="fa fa-phone me-2"></i> 02-123-4567</p>
        <p><i class="fa fa-map-marker me-2"></i> Seoul, South Korea</p>
      </div>
    </div>
    
    <div class="copyright">
      <p>&copy; 2026 Sinterceptor.AI. Created by <b>Your Name</b>. All rights reserved.</p>
    </div>
  </div>
</footer>