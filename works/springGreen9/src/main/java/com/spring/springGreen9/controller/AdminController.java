package com.spring.springGreen9.controller;

import java.io.File;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.spring.springGreen9.service.AdminService;
import com.spring.springGreen9.service.AiService;
import com.spring.springGreen9.service.MemberService;
import com.spring.springGreen9.service.ShopService;
import com.spring.springGreen9.service.BoardService; 
import com.spring.springGreen9.service.SuggestionService;
import com.spring.springGreen9.vo.AiLogVO;
import com.spring.springGreen9.vo.GiftVO;
import com.spring.springGreen9.vo.MemberVO;
import com.spring.springGreen9.vo.SysLogVO;
import com.spring.springGreen9.vo.BoardVO; 
import com.spring.springGreen9.vo.BadWordVO;
import com.spring.springGreen9.vo.SuggestionVO;

@Controller
@RequestMapping("/admin")
public class AdminController {

  @Autowired
  ShopService shopService; 

  @Autowired
  MemberService memberService;
    
  @Autowired
  AiService aiService; 
  
  @Autowired
  AdminService adminService;
  
  @Autowired
  BoardService boardService; 

  @Autowired
  SuggestionService suggestionService;

  @GetMapping("/adminMain")
  public String adminMainGet(Model model) {
    List<BoardVO> inquiryVos = boardService.getRecentInquiryList();
    model.addAttribute("inquiryVos", inquiryVos);
    return "admin/adminMain"; 
  }

  // --- 💡 [추가] 관리자용 제안 게시판 상세 보기 (경로 오류 완벽 해결!) ---
  @GetMapping("/suggestionView")
  public String adminSuggestionView(@RequestParam(name="s_no") int s_no, Model model) {
    // 1. 조회수 증가
    suggestionService.setReadCountPlus(s_no);
    
    // 2. 내용 가져오기
    SuggestionVO vo = suggestionService.getSuggestionContent(s_no);
    model.addAttribute("vo", vo);
    
    // 3. 뷰 리턴 (admin 폴더 내부로 안전하게 이동)
    return "suggestion/suggestion";
  }

  @GetMapping("/adminBoardList")
  public String adminBoardListGet(Model model) {
    List<BoardVO> vos = boardService.getBoardList();
    model.addAttribute("vos", vos);
    return "admin/adminBoardList"; 
  }

  @GetMapping("/adminShopList")
  public String adminShopListGet(Model model) {
    List<GiftVO> vos = shopService.getGiftList();
    model.addAttribute("vos", vos);
    return "admin/adminShopList"; 
  }

  @GetMapping("/adminShopInput")
  public String adminShopInputGet(HttpServletRequest request, Model model) {
    String realPath = request.getSession().getServletContext().getRealPath("/resources/images/");
    
    File path = new File(realPath);
    if(!path.exists()) path.mkdirs();
    
    String[] files = path.list(); 
    model.addAttribute("files", files);
    
    return "admin/adminShopInput"; 
  }

  @PostMapping("/adminShopInput")
  public String adminShopInputPost(MultipartFile fName, GiftVO vo, HttpServletRequest request, HttpSession session, 
                                   @RequestParam(name="serverFile", defaultValue="") String serverFile) {
    
    String uploadPath = request.getSession().getServletContext().getRealPath("/resources/images/");
    String fileName = "";
    
    if (fName != null && !fName.isEmpty()) {
      fileName = fName.getOriginalFilename();
    } 
    else if (!serverFile.equals("")) {
      fileName = serverFile;
    }
    
    vo.setProductImage(fileName);
    
    int res = shopService.setGiftInput(fName, vo, uploadPath);
    
    if(res != 0) {
      String mid = (String) session.getAttribute("sMid");
      adminService.insertSysLog("shop", "insert", mid, "[" + vo.getProductName() + "] 신규 상품을 등록했습니다.");
      return "redirect:/admin/adminShopList";
    }
    else return "redirect:/admin/adminShopInput";
  }

  @GetMapping("/adminShopDelete")
  public String adminShopDeleteGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    shopService.setGiftDelete(idx);

    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("shop", "delete", mid, idx + "번 상품을 삭제 처리했습니다.");
    
    return "redirect:/admin/adminShopList";
  }

  @GetMapping("/adminShopRefund")
  public String adminShopRefundGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("gift", "refund", mid, idx + "번 주문에 대한 환불 승인 처리를 완료했습니다.");
    
    return "redirect:/admin/adminShopList";
  }

  @GetMapping("/memberList")
  public String memberListGet(Model model) {
    List<MemberVO> vos = memberService.getMemberList();
    model.addAttribute("vos", vos);
    return "member/memberList";
  }

  @GetMapping("/memberDelete")
  public String memberDeleteGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    memberService.setMemberDelete(idx);
    
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("member", "delete", mid, idx + "번 회원을 탈퇴 처리했습니다.");
    
    return "redirect:/admin/memberList";
  }

  @GetMapping("/memberRestore")
  public String memberRestoreGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    memberService.setMemberRestore(idx);
    
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("member", "restore", mid, idx + "번 회원의 계정를 복구했습니다.");
    
    return "redirect:/admin/memberList";
  }

  @GetMapping("/memberUpdate")
  public String memberUpdateGet(@RequestParam(name="idx", defaultValue="0") int idx, Model model) {
    MemberVO vo = memberService.getMemberIdxCheck(idx);
    model.addAttribute("vo", vo);
    return "admin/memberUpdate";
  }

  @PostMapping("/memberUpdate")
  public String memberUpdatePost(MemberVO vo, HttpSession session) {
    int res = memberService.setMemberAdminUpdate(vo);

    if(res != 0) {
      String mid = (String) session.getAttribute("sMid");
      adminService.insertSysLog("member", "update", mid, vo.getMid() + " 회원의 정보를 수정했습니다.");
      return "redirect:/admin/memberList";
    }
    else return "redirect:/admin/memberUpdate?idx=" + vo.getIdx();
  }

  @GetMapping("/aiLog")
  public String aiLogGet(Model model) {
    List<AiLogVO> logVos = aiService.getAiLogList();
    model.addAttribute("logVos", logVos);

    return "admin/aiLog";
  }

  @GetMapping("/systemLog")
  public String systemLogGet() {
    return "admin/systemLog";
  }

  @ResponseBody
  @GetMapping("/sysLogList")
  public List<SysLogVO> sysLogListGet() {
    return adminService.getSysLogList();
  }

  @ResponseBody
  @GetMapping("/recentInquiryList")
  public List<BoardVO> recentInquiryListGet() {
    return boardService.getRecentInquiryList();
  }

  // --- 🚀 [관리자 전용] 게시글 삭제 로직 추가 ---
  @GetMapping("/boardDelete")
  public String adminBoardDeleteGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    // 보안: 관리자(sLevel 0)인지 똬악 확인!
    int sLevel = session.getAttribute("sLevel") == null ? 99 : (int) session.getAttribute("sLevel");

    if(sLevel == 0) {
      boardService.setBoardDelete(idx);

      // 로그 남기기
      String mid = (String) session.getAttribute("sMid");
      adminService.insertSysLog("board", "delete", mid, idx + "번 게시글을 관리자 권한으로 삭제했습니다.");
    }

    // 삭제 후 다시 '게시글 관리' 페이지로 똬악 리다이렉트!
    return "redirect:/admin/adminBoardList";
  }

  // 🤬 V2.0 금지어 관리 페이지
  @GetMapping("/badWordList")
  public String badWordListGet(Model model) {
    List<BadWordVO> vos = adminService.getBadWordList();
    model.addAttribute("vos", vos);
    return "admin/badWordList";
  }

  // 🤬 V2.0 금지어 추가하기 (AJAX)
  @ResponseBody
  @PostMapping("/badWordInput")
  public String badWordInputPost(String word, HttpSession session) {
    adminService.setBadWordInput(word);
    
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("bad_word", "insert", mid, "[" + word + "] 금지어를 새로 등록했습니다.");
    
    return "1";
  }

  // 🤬 V2.0 금지어 삭제하기 (AJAX)
  @ResponseBody
  @PostMapping("/badWordDelete")
  public String badWordDeletePost(int idx, @RequestParam(name="word", defaultValue="") String word, HttpSession session) {
    adminService.setBadWordDelete(idx);
    
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("bad_word", "delete", mid, idx + "번 금지어(" + word + ")를 삭제했습니다.");
    
    return "1";
  }

  // 🚨 V2.0 정지 회원 사면(Pardon) 로직
  @GetMapping("/memberPardon")
  public String memberPardonGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    // 1. 회원 정보 복구 (Level 1, warning 0)
    memberService.setMemberPardon(idx);

    // 2. 로그 남기기
    String mid = (String) session.getAttribute("sMid");
    adminService.insertSysLog("member", "pardon", mid, idx + "번 회원의 계정 정지를 해제하고 사면했습니다.");

    return "redirect:/admin/memberList";
  }
}