package com.spring.springGreen9.dao;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.spring.springGreen9.vo.SuggestionVO;

public interface SuggestionDAO {

	List<SuggestionVO> getSuggestionList();

	int setSuggestionInput(@Param("vo") SuggestionVO vo);

	SuggestionVO getSuggestionContent(@Param("s_no") int s_no);

	void setReadCountPlus(@Param("s_no") int s_no);

}
