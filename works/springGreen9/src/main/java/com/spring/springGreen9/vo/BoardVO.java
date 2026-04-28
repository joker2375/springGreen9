package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BoardVO {
  private int idx;            // 게시글 고유번호
  private String mid;         // 작성자 아이디
  private String category;    // 구분 (문의 / 제안 / 후기) 🚀
  private String title;       // 글 제목
  private String content;     // 글 내용
  private String wDate;       // 작성일 (카멜 표기법 유지!)
  private int readNum;        // 조회수
  
  // 닉네임처럼 member 테이블에서 조인해서 가져올 필드
  private String nickName;   

  // 🚀 [신규 추가] 관리자 답변 관련 필드 똬악!
  private String ansContent;  // 관리자 답변 내용
  private int ansState;       // 답변 상태 (0:대기, 1:완료)

  /* ----------------------------------------------------------- */
  /* 🚀 [드디어 추가!] 후기 별점 데이터를 담을 필드 🦾 */
  
  private int star;           // 별점 (1~5)
  
  /* ----------------------------------------------------------- */
}