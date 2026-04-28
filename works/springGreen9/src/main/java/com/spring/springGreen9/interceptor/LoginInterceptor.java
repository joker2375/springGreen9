package com.spring.springGreen9.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import com.spring.springGreen9.service.MemberService;
import com.spring.springGreen9.vo.MemberVO;

/* 🚀 HandlerInterceptorAdapter를 상속받아야 스프링이 검문소로 인정해줘! */
public class LoginInterceptor extends HandlerInterceptorAdapter {

  @Autowired
  MemberService memberService;

  @Override
  public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
    HttpSession session = request.getSession();
    String mid = (String) session.getAttribute("sMid");

    // 1. 로그인이 되어 있는 상태인지 똬악 확인!
    if (mid != null) {
      // 2. DB에서 이 사용자의 최신 정보를 똬악 가져와 (실시간 등급 체크용)
      MemberVO vo = memberService.getMemberIdCheck(mid);
      
      // 3. 만약 등급이 99(활동정지)라면? 🚨
      if (vo != null && vo.getLevel() == 99) {
        // 세션 무효화 (로그아웃 처리) 똬악!
        session.invalidate();
        
        // 정지 안내 페이지로 강제 이동! (URL은 네 프로젝트 상황에 맞게 수정해)
        response.sendRedirect(request.getContextPath() + "/message/memberStop");
        
        return false; // 컨트롤러로 못 가게 똬악 막기!
      }
    }
    
    return true; // 정지 아니면 "통과!" 하고 컨트롤러로 보내줌
  }
}