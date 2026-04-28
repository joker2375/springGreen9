package com.spring.springGreen9.controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.spring.springGreen9.service.MemberService;
import com.spring.springGreen9.service.ShopService;
import com.spring.springGreen9.service.AdminService; // 🚀 로그 기록을 위해 추가!
import com.spring.springGreen9.vo.GiftVO;
import com.spring.springGreen9.vo.MemberVO;

@Controller
@RequestMapping("/shop")
public class ShopController {

  @Autowired
  MemberService memberService;

  @Autowired
  ShopService shopService;

  @Autowired
  AdminService adminService; // 🦾 시스템 로그 서비스를 똬악 주입!

  // 1. 기프트샵 메인 화면 로딩 🌌
  @GetMapping("/giftShop")
  public String giftShopGet(HttpSession session, Model model) {
    String mid = (String) session.getAttribute("sMid");
    
    if(mid != null) {
      MemberVO vo = memberService.getMemberIdCheck(mid);
      model.addAttribute("vo", vo);
    }
    
    List<GiftVO> shopVos = shopService.getGiftList();
    model.addAttribute("shopVos", shopVos);
    
    return "shop/giftShop";
  }

  // 2. [구매 로직] 포인트 차감 후 로그 기록 및 세션 갱신! 🦾
  @ResponseBody
  @PostMapping("/giftBuy")
  public String giftBuyPost(String mid, int giftIdx, int price, HttpSession session) {
    // 서비스 호출 (포인트 차감 & 구매 내역 저장)
    int res = shopService.setGiftBuy(mid, giftIdx, price);
    
    // 성공 시 세션 정보를 최신 DB 정보로 교체! 🚀
    if(res == 1) {
      MemberVO vo = memberService.getMemberIdCheck(mid);
      session.setAttribute("sVO", vo); 

      // 🚀 [실시간 로그 추가] 사용자가 물건을 사면 관리자 로그에 똬악!
      adminService.insertSysLog("shop", "buy", mid, price + "포인트 상품(No." + giftIdx + ")을 구매했습니다.");
    }
    
    return res + ""; 
  }

  // 3. [환불 로직] 포인트 복구 후 로그 기록 및 세션 갱신! 🚀
  @ResponseBody
  @PostMapping("/giftRefund")
  public String giftRefundPost(HttpSession session, int logIdx, int price) {
    String mid = (String) session.getAttribute("sMid");
    
    // 서비스 호출 (포인트 반환 & 로그 삭제) 🦾
    int res = shopService.setGiftRefund(mid, logIdx, price);
    
    // 성공 시 세션 정보를 다시 갱신해서 메인 포인트 복구 확인!
    if(res == 1) {
      MemberVO vo = memberService.getMemberIdCheck(mid);
      session.setAttribute("sVO", vo); 

      // 🚀 [실시간 로그 추가] 사용자가 환불을 요청하면 관리자 로그에 똬악!
      adminService.insertSysLog("shop", "refund", mid, "구매 기록(" + logIdx + ")에 대해 " + price + "포인트 환불을 진행했습니다.");
    }
    
    return res + ""; 
  }
}