package com.spring.springGreen9.controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.spring.springGreen9.service.AiService;
import com.spring.springGreen9.service.MemberService;
import com.spring.springGreen9.service.ShopService;
import com.spring.springGreen9.service.AdminService; // 🚀 로그 기록을 위해 추가!
import com.spring.springGreen9.vo.GiftVO; 
import com.spring.springGreen9.vo.MemberVO;

@Controller
@RequestMapping("/member") 
public class MemberController {

  @Autowired
  MemberService memberService;

  @Autowired
  AiService aiService;

  @Autowired
  ShopService shopService; 

  @Autowired
  AdminService adminService; // 🦾 시스템 로그 서비스를 똬악 주입!
  
  /* 🚨 @Autowired LoginInterceptor loginInterceptor;  
     문제가 되었던 이 부분만 똬악 삭제했어!  
  */

  // 1. 로그인 화면 가기 🌌
  @GetMapping("/memberLogin")
  public String memberLoginGet() {
    return "member/memberLogin";
  }

  // 2. 로그인 처리 (관리자 레벨 체크 및 세션 동기화 + 로그 추가!) 🦾
  @PostMapping("/memberLogin")
  public String memberLoginPost(String mid, String pwd, HttpSession session) {
    MemberVO vo = memberService.getMemberLoginCheck(mid, pwd);
    if(vo != null) {
      
      // 🚨 [핵심 수정] 404 방지! 정지 회원은 홈으로 보내며 메시지 파라미터 전달 🚨
      if(vo.getLevel() == 99) {
        // 존재하지 않는 /message/memberStop 대신 홈(/)으로 보내고 msg 꼬리표를 똬악!
        return "redirect:/?msg=memberStop";
      }

      // 🚀 [핵심] nav.jsp가 읽을 수 있도록 세션 스코프에 확실히 저장! 🌌
      session.setAttribute("sMid", vo.getMid()); 
      session.setAttribute("sNickName", vo.getNickName());
      session.setAttribute("sLevel", vo.getLevel());
      
      // 🚀 [실시간 로그 추가] 로그인 성공 시 로그 기록! 
      adminService.insertSysLog("login", "access", vo.getMid(), "시스템에 접속했습니다.");
      
      // 🦾 관리자(0)와 일반 회원 분기 처리
      if(vo.getLevel() == 0) {
        return "redirect:/admin/adminMain";
      } else {
        return "redirect:/member/memberMain";
      }
    }
    return "redirect:/member/memberLogin";
  }
  
  
  
  
  

  // 3. 회원가입 화면 가기 🚀
  @GetMapping("/memberJoin")
  public String memberJoinGet() {
    return "member/memberJoin";
  }

  // 4. 회원가입 처리 (서비스의 setMemberJoinOk 사용) 🌌
  @PostMapping("/memberJoin")
  public String memberJoinPost(MemberVO vo) {
    int res = memberService.setMemberJoinOk(vo);
    if(res == 1) {
      // 🚀 [실시간 로그 추가] 신규 회원 가입 시 로그 기록!
      adminService.insertSysLog("member", "join", vo.getMid(), "새로운 회원으로 가입했습니다. 환영합니다!");
      return "redirect:/member/memberLogin";
    }
    else return "redirect:/member/memberJoin";
  }

  // 5. 로그아웃 처리 🦾
  @GetMapping("/memberLogout")
  public String memberLogoutGet(HttpSession session) {
    // 🚀 [중요] 세션 무효화(invalidate) 전에 아이디를 먼저 꺼내서 로그를 남겨야 해! 🌌
    String mid = (String) session.getAttribute("sMid");
    
    if(mid != null) {
      adminService.insertSysLog("login", "logout", mid, "시스템에서 로그아웃했습니다.");
    }

    session.invalidate(); 
    return "redirect:/";
  }

  // 6. 일반 회원 전용 메인 화면 (마이페이지)
  @GetMapping("/memberMain")
  public String memberMainGet(HttpSession session, Model model) {
    String mid = (String) session.getAttribute("sMid");
    if(mid == null) return "redirect:/member/memberLogin";
    
    MemberVO vo = memberService.getMemberIdCheck(mid);
    int chatCount = aiService.getMemberChatCount(mid); 
    
    model.addAttribute("vo", vo);
    model.addAttribute("chatCount", chatCount); 
    return "member/memberMain";
  }
  
  // 7. 회원 정보 수정 화면 가기
  @GetMapping("/memberUpdate")
  public String memberUpdateGet(HttpSession session, Model model) {
    String mid = (String) session.getAttribute("sMid");
    if(mid == null) return "redirect:/member/memberLogin";
    MemberVO vo = memberService.getMemberIdCheck(mid);
    model.addAttribute("vo", vo);
    return "member/memberUpdate";
  }

  // 8. 회원 정보 수정 처리 (수정 후 세션 닉네임 즉시 갱신! 🦾)
  @PostMapping("/memberUpdateOk")
  public String memberUpdateOkPost(MemberVO vo, HttpSession session) {
    int res = memberService.setMemberUpdateOk(vo);
    if(res == 1) {
      // 🚀 [중요] 수정된 닉네임을 세션에 다시 구워줘야 nav.jsp가 바로 알아채!
      session.setAttribute("sNickName", vo.getNickName());
      
      // 🚀 [실시간 로그 추가] 정보 수정 로그 기록!
      adminService.insertSysLog("member", "update", vo.getMid(), "회원 정보를 수정했습니다.");
      
      return "redirect:/member/memberMain";
    }
    else {
      return "redirect:/member/memberUpdate";
    }
  }

  // 🌌 나의 기프트박스(보관함) 조회
  @GetMapping("/myGiftBox")
  public String myGiftBoxGet(HttpSession session, Model model) {
    String mid = (String) session.getAttribute("sMid");
    if(mid == null) return "redirect:/member/memberLogin"; 
    
    MemberVO vo = memberService.getMemberIdCheck(mid);
    model.addAttribute("vo", vo);

    List<GiftVO> vos = shopService.getMyGiftBox(mid);
    model.addAttribute("vos", vos);
    
    return "member/myGiftBox";
  }
}