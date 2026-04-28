package com.spring.springGreen9.dao;

import java.util.List;

import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import com.spring.springGreen9.vo.AiChatVO;
import com.spring.springGreen9.vo.AiLogVO;
import com.spring.springGreen9.vo.AiVO;

@Repository
public interface AiDAO { 

    // 1. AI 생성 정보 저장
    int setAiCreateOk(@Param("vo") AiVO vo);

    // 2. 해당 회원이 생성한 AI 리스트 가져오기
    List<AiVO> getAiList(@Param("mid") String mid);

    // 3. 특정 AI의 상세 정보 가져오기 (채팅창 진입 시)
    AiVO getAiChatInfo(@Param("idx") int idx);

    // 4. 생성된 AI 삭제
    void setAiDelete(@Param("idx") int idx);

    // 5. 이전 채팅 내역(로그) 불러오기
    List<AiChatVO> getAiChatLog(@Param("idx") int idx, @Param("mid") String mid);

    // 6. 사용자의 질문과 AI의 대답을 DB에 저장 (핵심!)
    void setAiChatSave(@Param("vo") AiChatVO vo);

    // 7. 회원의 전체 채팅 횟수 조회 (통계용)
    int getMemberChatCount(@Param("mid") String mid);

    // 8. 관리자용 전체 AI 로그 리스트
    List<AiLogVO> getAiLogList();

    /**
     * 🚀 제미나이 API로부터 받은 응답 문자열을 처리하거나 
     * 특정 조건의 응답을 DB에서 가져올 때 사용하는 메서드
     * (기존 코드를 유지하며 파라미터 명확화)
     */
    String getGeminiResponse(@Param("prompt") String prompt);

    // 🎁 V2.0 기능: 호감도 업데이트
    void setAiAffinityUpdate(@Param("idx") int idx, @Param("amount") int amount);

    // 🌍 V2.0 기능: 공개 여부 업데이트
    void setAiPublicUpdate(@Param("idx") int idx, @Param("isPublic") String isPublic);
    
    // 🌍 V2.0 기능: 공개 AI 리스트
    List<AiVO> getPublicAiList();

}