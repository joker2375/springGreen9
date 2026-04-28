package com.spring.springGreen9.dao;

import com.spring.springGreen9.vo.GiftVO;
import java.util.List;
import org.apache.ibatis.annotations.Param;

public interface ShopDAO {
    // 🦾 기프티콘 상품 등록하기
    public int setGiftInput(@Param("vo") GiftVO vo);

    // 🦾 나중에 상품 삭제할 때 쓸 메서드도 미리 생각하기! ㅋㅋㅋ
    public int setGiftDelete(@Param("idx") int idx);

    // 🦾 [추가 완료] 전체 상품 리스트 가져오기 (관리자/유저 공용) 🌌
    public List<GiftVO> getGiftList();

    // 🌌 [신규 추가] 내 기프티콘 보관함 리스트 가져오기 🦾
    // 맵퍼의 id="getMyGiftBox"와 연결되어 mid에 해당하는 구매 내역을 똬악! 가져와! ㅋㅋㅋ
    public List<GiftVO> getMyGiftBox(@Param("mid") String mid);

    public int updateUserPoint(@Param("mid")String mid,@Param("price") int price);

    public int setGiftBuyStore(@Param("mid")String mid,@Param("giftIdx") int giftIdx);

    public int updateUserPointRefund(@Param("mid")String mid,@Param("price") int price);

    public int setGiftRefundDelete(@Param("logIdx")int logIdx);

    // 🚀 [에러 해결!] XML의 #{giftIdx}와 이름을 똬악! 맞춰줬어 🌌
    public void deleteGiftLogWithProduct(@Param("giftIdx") int giftIdx);
}