package com.spring.springGreen9.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.springGreen9.dao.BoardDAO;
import com.spring.springGreen9.vo.BoardVO;

@Service
public class BoardServiceImpl implements BoardService {

	@Autowired
	BoardDAO boardDAO;
	
	@Override
	public List<BoardVO> getBoardList() {
		return boardDAO.getBoardList();
	}

	@Override
	public int setBoardInput(BoardVO vo) {
		return boardDAO.setBoardInput(vo);
	}

	@Override
	public List<BoardVO> getRecentInquiryList() {
	  return boardDAO.getRecentInquiryList();
	}

	@Override
	public void setReadNumPlus(int idx) {
		boardDAO.setReadNumPlus(idx);
	}

	@Override
	public BoardVO getBoardContent(int idx) {
		return boardDAO.getBoardContent(idx);
	}

	@Override
	public void setBoardDelete(int idx) {
		boardDAO.setBoardDelete(idx);
	}

	@Override
	public void setBoardAnswerInput(int idx, String ansContent) {
		boardDAO.setBoardAnswerInput(idx, ansContent);
	}

	@Override
	public List<BoardVO> getBoardCategoryList(String string) {
		return boardDAO.getBoardCategoryList(string);
	}

	/* ----------------------------------------------------------- */
	/* 🚀 [후기 전용 테이블(review) 서비스 로직 추가] 🦾 */

	@Override
	public List<BoardVO> getReviewList() {
		return boardDAO.getReviewList();
	}

	@Override
	public int setReviewInput(BoardVO vo) {
		return boardDAO.setReviewInput(vo);
	}

}