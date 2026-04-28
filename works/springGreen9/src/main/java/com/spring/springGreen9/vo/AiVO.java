package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AiVO {
    private int idx;
    private String mid;
    private String aiName;    /* 🦾 언더바 삭제 상태 유지! */
    private String userCall;
    
    // 🚀 [수정] DB 컬럼 및 생성 폼과 맞추기 위해 변수명을 일치시켰습니다!
    private String persona; 
    
    // 🚀 [수정] DB 컬럼 및 생성 폼과 맞추기 위해 변수명을 일치시켰습니다!
    private String backstory;
    
    private String aiImage;
    private String createdDate;
    
    // 🚀 후기 별점 필드 유지!
    private int star;
    
    // 🎁 V2.0 기능 추가 (호감도, 공개 여부)
    private int affinity;
    private String isPublic;
}