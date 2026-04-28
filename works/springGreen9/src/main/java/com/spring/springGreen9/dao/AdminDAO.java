package com.spring.springGreen9.dao;

import java.util.List;
import org.mybatis.spring.SqlSessionTemplate; // 🚀 이걸로 임포트 확인!
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import com.spring.springGreen9.vo.SysLogVO;
import com.spring.springGreen9.vo.BadWordVO;

@Repository
public class AdminDAO {

  @Autowired
  SqlSessionTemplate sqlSession; // 🦾 SqlSession 대신 SqlSessionTemplate 사용!

  String namespace = "com.spring.springGreen9.dao.AdminDAO";

  public List<SysLogVO> getSysLogList() {
    return sqlSession.selectList(namespace + ".getSysLogList");
  }

  public void setSysLogInput(SysLogVO vo) {
    sqlSession.insert(namespace + ".setSysLogInput", vo);
  }

  public List<BadWordVO> getBadWordList() {
    return sqlSession.selectList(namespace + ".getBadWordList");
  }

  public void setBadWordInput(String word) {
    sqlSession.insert(namespace + ".setBadWordInput", word);
  }

  public void setBadWordDelete(int idx) {
    sqlSession.delete(namespace + ".setBadWordDelete", idx);
  }
}