package com.spring.springGreen9.controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import com.spring.springGreen9.service.SuggestionService;
import com.spring.springGreen9.vo.SuggestionVO;

@Controller
@RequestMapping("/suggestion")
public class SuggestionController {

  @Autowired
  SuggestionService suggestionService;

  @RequestMapping("/test")
  @ResponseBody
  public String test() {
    return "ok - SuggestionController is working!";
  }

  // 1. 제안 게시판 목록 보기
  @RequestMapping(value = "/suggestionList", method = RequestMethod.GET) 
  public String suggestionList(Model model) {
    List<SuggestionVO> vos = suggestionService.getSuggestionList();
    model.addAttribute("vos", vos);
    return "suggestion/suggestionList";
  }

  // 2. 제안 글쓰기 폼 이동
  @RequestMapping(value = "/suggestionInput", method = RequestMethod.GET)
  public String suggestionInput(HttpSession session) {
    String mid = (String) session.getAttribute("sMid");
    if(mid == null) return "redirect:/member/memberLogin";
    
    return "suggestion/suggestionInput";
  }

  // 3. 제안 글 등록 처리
  @RequestMapping(value = "/suggestionInput", method = RequestMethod.POST)
  public String suggestionInputPost(SuggestionVO vo, HttpSession session) {
    String mid = (String) session.getAttribute("sMid"); 
    
    if(mid == null) return "redirect:/member/memberLogin";
    
    vo.setWriter(mid);
    
    int res = suggestionService.setSuggestionInput(vo);
    
    if(res == 1) return "redirect:/suggestion/suggestionList";
    else return "redirect:/suggestion/suggestionInput";
  }

  // 4. 제안 내용 보기 🚀 (이름을 더 유니크하게 변경)
  @RequestMapping(value = "/suggestionView", method = RequestMethod.GET)
  public String suggestionView(@RequestParam(name="s_no") int s_no, Model model) {
    suggestionService.setReadCountPlus(s_no);
    SuggestionVO vo = suggestionService.getSuggestionContent(s_no);
    model.addAttribute("vo", vo);
    return "suggestion/suggestionDetail";
  }
}