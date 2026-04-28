package com.spring.springGreen9.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.spring.springGreen9.dao.AdminDAO;
import com.spring.springGreen9.vo.SysLogVO;
import com.spring.springGreen9.vo.BadWordVO;

@Service
public class AdminServiceImpl implements AdminService {

  @Autowired
  AdminDAO adminDAO;
  
  // 1. 실시간 로그 리스트 가져오기 (조회용) 🌌
  @Override
  public List<SysLogVO> getSysLogList() {
    return adminDAO.getSysLogList();
  }

  // 2. 시스템 로그 기록하기 (저장용) 🚀
  // 환불, 등록, 삭제 등 모든 활동이 이 메소드를 통해 DB에 저장돼!
  @Override
  public void insertSysLog(String category, String activity_type, String mid, String content) {
    // 데이터를 담을 바구니(VO) 만들기
    SysLogVO vo = new SysLogVO();
    
    // 넘어온 재료들을 바구니에 똬악 담기 🦾
    vo.setCategory(category);
    vo.setActivity_type(activity_type);
    vo.setMid(mid);
    vo.setContent(content);
    
    // DAO에게 DB에 넣어달라고 부탁하기
    adminDAO.setSysLogInput(vo); 
  }

  // 3. 금지어 목록 가져오기 🤬
  @Override
  public List<BadWordVO> getBadWordList() {
    return adminDAO.getBadWordList();
  }

  // 4. 금지어 추가하기 🚨
  @Override
  public void setBadWordInput(String word) {
    adminDAO.setBadWordInput(word);
  }

  // 5. 금지어 삭제하기 🗑️
  @Override
  public void setBadWordDelete(int idx) {
    adminDAO.setBadWordDelete(idx);
  }
}