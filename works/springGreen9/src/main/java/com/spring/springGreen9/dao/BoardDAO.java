package com.spring.springGreen9.dao;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.spring.springGreen9.vo.BoardVO;

public interface BoardDAO {

  // 1. 전체 게시판 목록 가져오기
  public List<BoardVO> getBoardList();

  // 2. 게시글 저장하기
  public int setBoardInput(@Param("vo") BoardVO vo);

  // 🚀 [신규 추가] 관리자용: 최신 1:1 문의글 5개만 가져오기 똬악!
  public List<BoardVO> getRecentInquiryList();

  public void setReadNumPlus(@Param("idx")int idx);

  public BoardVO getBoardContent(@Param("idx")int idx);

  public void setBoardDelete(@Param("idx")int idx);

  public void setBoardAnswerInput(@Param("idx")int idx,@Param("ansContent") String ansContent);

  // 🚀 [수정] XML의 #{category}와 이름을 똬악 맞추기 위해 @Param("category")로 변경!
  public List<BoardVO> getBoardCategoryList(@Param("category") String category);

  /* ----------------------------------------------------------- */
  /* 🚀 [후기 전용 테이블(review) 메서드 추가] 🦾 */

  // 1. 후기 전체 리스트 가져오기 (XML의 getReviewList와 연결)
  public List<BoardVO> getReviewList();

  // 2. 후기 저장하기 (XML의 setReviewInput과 연결)
  public int setReviewInput(@Param("vo") BoardVO vo);
  
}