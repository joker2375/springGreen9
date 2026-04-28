package com.spring.springGreen9.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

/* 🦾 기프트샵 데이터 바구니 (Value Object) */
@Getter
@Setter
@ToString
public class GiftVO {
    // 1. gift_shop 테이블 필드 (상품 정보)
    private int idx;             // 상품 고유 번호
    private String category;     // 카테고리 (편의점, 카페, 치킨 등)
    private String productName;  // 상품명 (DB: product_name -> 맵퍼에서 AS로 매칭! 🌌)
    private int price;           // 필요 포인트
    private String productImage; // 상품 이미지 파일명 (DB: product_image -> 맵퍼에서 AS로 매칭! 🦾)
    private String content;      // 상품 상세 설명
    
    // 2. gift_log 테이블 필드 (구매 내역 - Join해서 담을 공간! 🌌)
    private String mid;          // 구매자 아이디
    private String buyDate;      // 구매 날짜 (DB: buy_date -> 맵퍼에서 AS로 매칭! ㅋㅋㅋ)
    
    // 🦾 [새로 추가된 자바 로직] 유효기간 1년 늘리기! 🌌
    private String expDate;      // 유효기간을 담을 변수

    // getExpDate를 호출할 때 자바에서 연도에 +1을 똬악! 해줌 ㅋㅋㅋ
    public String getExpDate() {
        if(this.buyDate == null || this.buyDate.length() < 4) return "";
        
        // 1. buyDate(예: 2026-04-13)에서 연도(2026)만 쏙 뽑아!
        String year = buyDate.substring(0, 4);
        
        // 2. 뽑은 연도에 1을 더해서 내년으로 만들어! 🦾
        int nextYear = Integer.parseInt(year) + 1;
        
        // 3. 다시 합쳐서 "2027-04-13" 형태의 1년 뒤 날짜 완성! 🌌
        return nextYear + buyDate.substring(4, 10);
    }
}