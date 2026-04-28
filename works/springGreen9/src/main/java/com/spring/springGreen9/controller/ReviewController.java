package com.spring.springGreen9.controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.spring.springGreen9.service.BoardService;
import com.spring.springGreen9.vo.BoardVO;

@Controller
@RequestMapping("/review")
public class ReviewController {

  @Autowired
  BoardService boardService;

  // 🚀 후기 리스트 보여주기 (review 테이블 전용)
  @GetMapping("/reviewList")
  public String reviewListGet(Model model) {
    // review 테이블 전용 메서드 호출
    List<BoardVO> vos = boardService.getReviewList(); 
    
    model.addAttribute("vos", vos);
    return "review/reviewList";
  }

  // 🚀 후기 작성 폼 보여주기 (GET 방식)
  @GetMapping("/reviewInput")
  public String reviewInputGet() {
    return "board/reviewInput";
  }

  // 🚀 후기 저장 처리 (POST 방식)
  @PostMapping("/reviewInput")
  public String reviewInputPost(BoardVO vo, HttpSession session) {
    String mid = (String) session.getAttribute("sMid");
    if(mid == null) return "redirect:/member/memberLogin";
    
    vo.setMid(mid);
    
    // review 테이블에 별점까지 저장하는 메서드
    int res = boardService.setReviewInput(vo); 
    
    if(res == 1) return "redirect:/review/reviewList";
    else return "redirect:/review/reviewInput";
  }

  /* ----------------------------------------------------------- */
  /* 🚀 [신규 추가] 개인정보처리방침 페이지 연결 🦾 */
  
  @GetMapping("/privacy")
  public String privacyGet() {
    // 파일 위치: WEB-INF/views/review/privacy.jsp 를 찾아감
    return "review/privacy";
  }
  
  /* ----------------------------------------------------------- */
}