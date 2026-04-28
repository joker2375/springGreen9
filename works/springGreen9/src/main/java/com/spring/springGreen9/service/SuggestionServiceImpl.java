package com.spring.springGreen9.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.springGreen9.dao.SuggestionDAO;
import com.spring.springGreen9.vo.SuggestionVO;

@Service
public class SuggestionServiceImpl implements SuggestionService {

  @Autowired
  SuggestionDAO suggestionDAO;

  @Override
  public List<SuggestionVO> getSuggestionList() {
    return suggestionDAO.getSuggestionList();
  }

  @Override
  public int setSuggestionInput(SuggestionVO vo) {
    return suggestionDAO.setSuggestionInput(vo);
  }

  @Override
  public SuggestionVO getSuggestionContent(int s_no) {
    return suggestionDAO.getSuggestionContent(s_no);
  }

  @Override
  public void setReadCountPlus(int s_no) {
    suggestionDAO.setReadCountPlus(s_no);
  }
  
}