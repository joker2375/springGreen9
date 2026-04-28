package com.spring.springGreen9.service;

import java.util.List;

import com.spring.springGreen9.vo.AiChatVO;
import com.spring.springGreen9.vo.AiLogVO;
import com.spring.springGreen9.vo.AiVO;

public interface AiService {

	int setAiCreateOk(AiVO vo);

	List<AiVO> getAiList(String mid);

	AiVO getAiChatInfo(int idx);

	void setAiDelete(int idx);

	List<AiChatVO> getAiChatLog(int idx, String mid);

	void setAiChatSave(AiChatVO vo);

	int getMemberChatCount(String mid);

	List<AiLogVO> getAiLogList();

	String getGeminiResponse(String prompt, String mimeType, String base64Image);

	void setAiAffinityUpdate(int idx, int amount);

	void setAiPublicUpdate(int idx, String isPublic);

	List<AiVO> getPublicAiList();

}
