package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class SysLogVO {
  private int idx;             // 로그 고유 번호
  private String category;     // 활동 분류 (shop, gift, ai, member)
  private String activity_type; // 활동 유형 (insert, delete, buy, create)
  private String mid;          // 활동 주체 아이디
  private String content;      // 상세 내용 (한글 메시지)
  private String log_date;     // 기록 일시
}