package com.spring.springGreen9.service;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import com.spring.springGreen9.vo.GiftVO;

public interface ShopService {

    // 🦾 [기존] 상품 등록 (파일 업로드 포함)
    int setGiftInput(MultipartFile fName, GiftVO vo, String uploadPath);

    // 🦾 [기존] 전체 상품 목록 가져오기
    List<GiftVO> getGiftList();

    // 🦾 [기존] 상품 삭제하기
    void setGiftDelete(int idx);

    // 🌌 [신규 추가] 사용자의 기프티콘 보관함 목록 가져오기 🦾
    // 로그인한 아이디(mid)를 전달해서 그 사람이 산 물건들만 똬악! 골라와! ㅋㅋㅋ
    List<GiftVO> getMyGiftBox(String mid);

		int setGiftBuy(String mid, int giftIdx, int price);

		int setGiftRefund(String mid, int logIdx, int price);

}