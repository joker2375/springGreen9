package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AiChatVO {
    private int idx;        // 채팅 고유 번호
    private int aiIdx;      // 대화 중인 AI 번호
    private String mid;     // 사용자 아이디
    
    private String aiName;  
    
    private String userMsg; // 사용자가 보낸 메시지
    private String aiMsg;   // AI가 응답한 메시지 (답변용)
    
    private String isUser;   // 사용자 여부 (Y/N)
    private String wDate;    // 대화 날짜 및 시간 (MyBatis 자동 매핑용)
    private String chatDate; // 대화 날짜 및 시간 (기존 코드 호환용)
}