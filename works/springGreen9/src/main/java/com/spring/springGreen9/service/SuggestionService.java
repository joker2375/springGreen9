package com.spring.springGreen9.service;

import java.util.List;

import com.spring.springGreen9.vo.SuggestionVO;

public interface SuggestionService {

	List<SuggestionVO> getSuggestionList();

	int setSuggestionInput(SuggestionVO vo);

	SuggestionVO getSuggestionContent(int s_no);

	void setReadCountPlus(int s_no);

}
