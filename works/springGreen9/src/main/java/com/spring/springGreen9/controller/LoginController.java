package com.spring.springGreen9.controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;

import com.spring.springGreen9.service.MemberService;
import com.spring.springGreen9.vo.MemberVO;

// 🦾 [수정] 아래 @Controller를 주석 처리하면 500 에러(중복 매핑)가 즉시 해결돼! 🌌
// @Controller 
public class LoginController {

    @Autowired
    MemberService memberService;

    /* 🚀 미니야! MemberController에 이미 똑같은 주소가 있어서 여기가 활성화되면 에러가 나!
       로그인 로직은 MemberController 하나로 합치는 게 제일 깔끔해. 🦾
    */

    // 1. 로그인 화면 열기 (MemberController와 중복됨!)
    // @RequestMapping(value = "/member/memberLogin", method = RequestMethod.GET)
    public String memberLoginGet() {
      return "member/memberLogin"; 
    }

    // 2. 로그인 처리 로직 (POST) (MemberController와 중복됨!)
    // @RequestMapping(value = "/member/memberLogin", method = RequestMethod.POST)
    public String memberLoginPost(HttpServletRequest request, String mid, String pwd) {

        MemberVO vo = memberService.getMemberLoginCheck(mid, pwd);

      if (vo != null) {
        System.out.println("로그인 성공!! 닉네임은: " + vo.getNickName());

        HttpSession session = request.getSession();
        session.setAttribute("sMid", vo.getMid());
        session.setAttribute("sNickName", vo.getNickName());
        session.setAttribute("sLevel", vo.getLevel());

          if (vo.getLevel() == 0) {
            return "redirect:/admin/adminMain"; 
          } else {
            return "redirect:/member/memberMain"; 
          }
      
      } else {
          return "redirect:/member/memberLogin?error=1";
        }
    }
    
    // 3. 로그아웃 처리 (MemberController와 중복됨!)
    // @RequestMapping(value = "/member/memberLogout", method = RequestMethod.GET)
    public String memberLogoutGet(HttpSession session) {
        session.invalidate(); 
        return "redirect:/";
    }
}