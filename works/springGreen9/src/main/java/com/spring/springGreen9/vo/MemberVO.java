package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class MemberVO {
  private int idx;
  private String mid;
  private String pwd;
  private String nickName;
  private String name;
  private String gender;
  private String birthday;
  private String tel;
  private String address;
  private String email;
  private String homePage;
  private String job;
  
  private int level;
  private int point;
  private int talkCnt;
  private int visitCnt;
  
  // 🚀 [수정 포인트] 메서드 대신 변수를 선언해야 DB 값이 여기 똬악 담겨!
  private int warning; 
  
  private String startDate;
  private String lastDate;
  private String userDel;
  private String userInfor;

}