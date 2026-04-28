package com.spring.springGreen9.service;

import java.util.List;

import com.spring.springGreen9.vo.BoardVO;

public interface BoardService {

	List<BoardVO> getBoardList();

	int setBoardInput(BoardVO vo);

	public List<BoardVO> getRecentInquiryList();

	void setReadNumPlus(int idx);

	BoardVO getBoardContent(int idx);

	void setBoardDelete(int idx);

	void setBoardAnswerInput(int idx, String ansContent);

	List<BoardVO> getBoardCategoryList(String string);

	List<BoardVO> getReviewList();

	int setReviewInput(BoardVO vo);
}
