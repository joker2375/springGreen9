package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AiLogVO {
    private int idx;            // 로그 고유번호
    private String mid;         // 유저 아이디
    private int aiIdx;          // 대화한 AI 고유번호 (외래키)
    private String content;     // 대화 내용 (유저가 보낸 거나 AI가 답한 거)
    private String sendDate;    // 대화 일시
    
    // 🌌 [조인용 필드] 관리자 페이지에서 AI 이름도 같이 보여주면 좋으니까! 🦾
    private String aiName;      // AI 이름
    private String aiImage;     // AI 이미지 (목록에서 썸네일 보여주기용)
    
    // 💰 포인트 기록도 남기고 싶다면 추가!
    private int point;          // 해당 대화로 얻은 포인트
}