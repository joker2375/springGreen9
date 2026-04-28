package com.spring.springGreen9.service;

import java.util.List;
import com.spring.springGreen9.vo.SysLogVO;
import com.spring.springGreen9.vo.BadWordVO;

public interface AdminService {

  // 1. 기존 로그 가져오기 (조회)
  List<SysLogVO> getSysLogList();

  // 2. 새로운 로그 저장하기 (기록) 🚀
  // 이 부분이 있어야 컨트롤러에서 "adminService.insertSysLog"를 부를 수 있어!
  void insertSysLog(String category, String activity_type, String mid, String content);

  // 3. 금지어 목록 가져오기 🤬
  List<BadWordVO> getBadWordList();

  // 4. 금지어 추가하기 🚨
  void setBadWordInput(String word);

  // 5. 금지어 삭제하기 🗑️
  void setBadWordDelete(int idx);
}