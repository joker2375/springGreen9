package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class SuggestionVO {
  private int s_no;          // 게시글 고유 번호
  private String title;      // 제안 제목
  private String content;    // 상세 내용
  private String writer;     // 작성자 아이디 (member 테이블의 mid)
  private String s_date;     // 작성 일시 (DB 컬럼명 s_date와 똬악 맞춤!)
  private int readcount;     // 조회수
}