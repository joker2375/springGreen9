package com.spring.springGreen9.controller;

import java.util.List;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import com.spring.springGreen9.service.BoardService;
import com.spring.springGreen9.vo.BoardVO;

@Controller
@RequestMapping("/board") /* 🚀 [수정] 다시 원래대로 /board로 돌려놨어! */
public class BoardController {

  @Autowired
  BoardService boardService;

  // 1. 일반 게시판 리스트 (문의 등)
  @RequestMapping(value = "/boardList", method = RequestMethod.GET)
  public String boardListGet(Model model) {
    List<BoardVO> vos = boardService.getBoardList();
    model.addAttribute("vos", vos);
    return "board/boardList";
  }

  // 2. 일반 글쓰기 페이지 가기 ✍️
  @RequestMapping(value = "/boardInput", method = RequestMethod.GET)
  public String boardInputGet() {
    return "board/boardInput";
  }

  // 3. 일반 글 저장하기 처리 🚀
  @RequestMapping(value = "/boardInput", method = RequestMethod.POST)
  public String boardInputPost(BoardVO vo, HttpSession session) {
    String mid = (String) session.getAttribute("sMid");

    if(mid == null) {
      return "redirect:/member/memberLogin";
    }

    vo.setMid(mid); // 작성자 아이디 세팅

    int res = boardService.setBoardInput(vo);

    if(res == 1) return "redirect:/board/boardList";
    else return "redirect:/board/boardInput";
  }

  // 4. 게시글 상세보기 🔍
  @RequestMapping(value = "/boardContent", method = RequestMethod.GET)
  public String boardContentGet(int idx, Model model) {
    boardService.setReadNumPlus(idx);

    BoardVO vo = boardService.getBoardContent(idx);
    model.addAttribute("vo", vo);

    return "board/boardContent";
  }

  // 5. 게시글 삭제 처리 🗑️
  @RequestMapping(value = "/boardDelete", method = RequestMethod.GET)
  public String boardDeleteGet(@RequestParam(name="idx", defaultValue="0") int idx, HttpSession session) {
    BoardVO vo = boardService.getBoardContent(idx);
    
    String sMid = (String) session.getAttribute("sMid");
    Integer sLevel = (Integer) session.getAttribute("sLevel");
    if(sLevel == null) sLevel = 99; 

    if(sLevel == 0 || (sMid != null && sMid.equals(vo.getMid()))) {
      boardService.setBoardDelete(idx);
      return "redirect:/board/boardList";
    } 
    else {
      return "redirect:/board/boardList";
    }
  }

  // 6. 관리자 답변 등록 처리 💬
  @RequestMapping(value = "/boardAnswerInput", method = RequestMethod.POST)
  public String boardAnswerInputPost(int idx, String ansContent, HttpSession session) {
    Integer sLevel = (Integer) session.getAttribute("sLevel");
    if(sLevel == null || sLevel != 0) {
      return "redirect:/board/boardContent?idx=" + idx;
    }

    boardService.setBoardAnswerInput(idx, ansContent);
    
    return "redirect:/board/boardContent?idx=" + idx;
  }
}