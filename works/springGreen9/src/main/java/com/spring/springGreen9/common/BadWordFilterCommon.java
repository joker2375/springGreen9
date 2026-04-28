package com.spring.springGreen9.common;

import java.util.List;
import com.spring.springGreen9.vo.BadWordVO;

public class BadWordFilterCommon {

  /**
   * 🕵️ 사용자가 입력한 글에 비속어가 있는지 검사하는 마법!
   * @param content 채팅 내용
   * @param badWordList DB에서 가져온 금지어 목록
   * @return 비속어가 있으면 true, 깨끗하면 false
   */
  public static boolean containsBadWord(String content, List<BadWordVO> badWordList) {
    if (content == null || content.trim().isEmpty()) return false;
    if (badWordList == null || badWordList.isEmpty()) return false;
    
    // 공백을 다 지워버려서 "바 보" 같은 꼼수도 똬악 잡아내기!
    String cleanContent = content.replaceAll("\\s", "");
    
    for (BadWordVO vo : badWordList) {
      String word = vo.getWord().replaceAll("\\s", "");
      if (cleanContent.contains(word)) {
        return true;
      }
    }
    return false;
  }
}