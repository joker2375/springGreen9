package com.spring.springGreen9.service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Value;

import com.spring.springGreen9.dao.AiDAO;
import com.spring.springGreen9.dao.MemberDAO;
import com.spring.springGreen9.vo.AiChatVO;
import com.spring.springGreen9.vo.AiLogVO;
import com.spring.springGreen9.vo.AiVO;

@Service
public class AiServiceImpl implements AiService {

  @Autowired
  AiDAO aiDAO;

  @Autowired
  MemberDAO memberDAO; 

  @Value("${google.gemini.apikey}")
  private String geminiApiKey;

  @Override
  public int setAiCreateOk(AiVO vo) {
    return aiDAO.setAiCreateOk(vo);
  }

  @Override
  public List<AiVO> getAiList(String mid) {
    return aiDAO.getAiList(mid);
  }

  @Override
  public AiVO getAiChatInfo(int idx) {
    return aiDAO.getAiChatInfo(idx);
  }

  @Override
  public void setAiDelete(int idx) {
    aiDAO.setAiDelete(idx);
  }

  @Override
  public List<AiChatVO> getAiChatLog(int idx, String mid) {
    return aiDAO.getAiChatLog(idx, mid);
  }

  @Override
  public void setAiChatSave(AiChatVO vo) {
    aiDAO.setAiChatSave(vo);
    
    if(vo.getIsUser() != null && vo.getIsUser().equals("Y")) {
      int count = aiDAO.getMemberChatCount(vo.getMid());
      if(count > 0 && count % 10 == 0) {
        memberDAO.setPointUpdate(vo.getMid(), 100);
      }
    }
  }

  @Override
  public int getMemberChatCount(String mid) {
    return aiDAO.getMemberChatCount(mid);
  }

  @Override
  public List<AiLogVO> getAiLogList() {
    return aiDAO.getAiLogList();
  }

  /**
   * 🚀 제미나이 API 연동 (이미지 분석 멀티모달 기능 추가!) 🦾
   */
  @Override
  public String getGeminiResponse(String prompt, String mimeType, String base64Image) {
    // 🚀 [최종 복구] 프로퍼티에서 주입받은 API 키 사용
    //System.out.println("====== [DEBUG] Injected API Key: [" + geminiApiKey + "] ======");
    String url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" + geminiApiKey.trim();
    
    int maxRetries = 3;
    int retryDelay = 2000; 

    for (int i = 0; i < maxRetries; i++) {
      try {
        URL apiURL = new URL(url);
        HttpURLConnection conn = (HttpURLConnection) apiURL.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        conn.setDoOutput(true);
        conn.setConnectTimeout(5000);
        conn.setReadTimeout(15000);
        
        String cleanPrompt = prompt.replace("\\", "\\\\")
                                   .replace("\"", "\\\"")
                                   .replace("\n", "\\n")
                                   .replace("\r", "\\r")
                                   .replace("\t", "\\t");
        
        // JSON 본문 구성 (텍스트 파트)
        StringBuilder jsonBuilder = new StringBuilder();
        jsonBuilder.append("{\"contents\": [{\"parts\": [");
        jsonBuilder.append("{\"text\": \"").append(cleanPrompt).append("\"}");
        
        // 이미지가 있으면 파트 추가 🦾
        if(base64Image != null && !base64Image.isEmpty()) {
            jsonBuilder.append(", {\"inline_data\": {");
            jsonBuilder.append("\"mime_type\": \"").append(mimeType).append("\",");
            jsonBuilder.append("\"data\": \"").append(base64Image).append("\"");
            jsonBuilder.append("}}");
        }
        
        jsonBuilder.append("]}]}");
        String jsonRequest = jsonBuilder.toString();

        try (OutputStream os = conn.getOutputStream()) {
            byte[] input = jsonRequest.getBytes("utf-8");
            os.write(input, 0, input.length);
        }

        int responseCode = conn.getResponseCode();
        
        if (responseCode == HttpURLConnection.HTTP_OK) {
            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "utf-8"));
            StringBuilder response = new StringBuilder();
            String responseLine;
            while ((responseLine = br.readLine()) != null) {
                response.append(responseLine.trim());
            }
            return response.toString();
        } 
        else if (responseCode == 429) { 
            System.out.println("Gemini API 429 Error - Retry " + (i + 1) + "/" + maxRetries);
            if (i < maxRetries - 1) {
              Thread.sleep(retryDelay); 
              continue;
            }
            throw new RuntimeException("사용자가 너무 많아 응답이 지연되고 있습니다. 잠시 후 다시 시도해 주세요. (429)");
        }
        else {
            throw new RuntimeException("API 요청 실패: HTTP " + responseCode);
        }

      } catch (Exception e) {
        System.out.println("Gemini API Error (Attempt " + (i + 1) + "): " + e.getMessage());
        if (i == maxRetries - 1) {
          String errorMessage = "서버가 일시적으로 혼잡합니다. 잠시 후 다시 시도해 주세요.";
          if (e.getMessage() != null) errorMessage = e.getMessage();
          return "{\"error\": {\"message\": \"" + errorMessage + "\"}}";
        }
        try { Thread.sleep(retryDelay); } catch (InterruptedException ie) {}
      }
    }
    return "{\"error\": {\"message\": \"AI 응답 서비스에 연결할 수 없습니다.\"}}";
  }

  @Override
  public void setAiAffinityUpdate(int idx, int amount) {
    aiDAO.setAiAffinityUpdate(idx, amount);
  }

  @Override
  public void setAiPublicUpdate(int idx, String isPublic) {
    aiDAO.setAiPublicUpdate(idx, isPublic);
  }

  @Override
  public List<AiVO> getPublicAiList() {
    return aiDAO.getPublicAiList();
  }
}