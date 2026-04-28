package com.spring.springGreen9.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody; // 🦾 비동기 응답용 추가!
import org.springframework.web.multipart.MultipartFile;
import java.util.Base64;

import com.spring.springGreen9.common.BadWordFilterCommon; // 🚀 비속어 필터 추가!
import com.spring.springGreen9.service.AdminService; // 🚀 로그 기록을 위해 추가!
import com.spring.springGreen9.service.AiService;
import com.spring.springGreen9.service.MemberService; // 🚀 경고 및 정지 처리를 위해 추가!
import com.spring.springGreen9.vo.AiChatVO; // 🦾 채팅 VO 추가!
import com.spring.springGreen9.vo.AiVO;
import com.spring.springGreen9.vo.BadWordVO;

@Controller
@RequestMapping("/ai")
public class AiController {

  @Autowired
  AiService aiService;

  @Autowired
  AdminService adminService; // 🦾 시스템 로그 서비스를 똬악 주입!

  @Autowired
  MemberService memberService; // 🦾 회원 관리 서비스를 똬악 주입!

  // 1. AI 창조 페이지를 띄워주는 메서드 (기존 유지)
  @RequestMapping(value = "/aiCreate", method = RequestMethod.GET)
  public String aiCreateGet() {
    return "ai/aiCreate";
  }

  // 🦾 2. 갤러리 선택 혹은 직접 업로드한 이미지를 처리해 AI를 생성하는 메서드
  @RequestMapping(value = "/aiCreateOk", method = RequestMethod.POST)
  public String aiCreateOkPost(HttpSession session, AiVO vo, 
          @RequestParam(value="fName", required=false) MultipartFile fName, HttpServletRequest request) {
    String mid = (String) session.getAttribute("sMid");
    
    // 직접 업로드한 파일 처리 🦾
    if(fName != null && !fName.isEmpty()) {
      try {
        String realPath = session.getServletContext().getRealPath("/resources/data/ai/images/");
        String oFileName = fName.getOriginalFilename();
        String sFileName = java.util.UUID.randomUUID().toString().substring(0, 8) + "_" + oFileName;
        
        java.io.File file = new java.io.File(realPath + sFileName);
        fName.transferTo(file);
        
        vo.setAiImage(sFileName); // DB에는 저장된 파일명으로 똬악!
      } catch (Exception e) {
        e.printStackTrace();
      }
    }
    
    vo.setMid(mid);
    int res = aiService.setAiCreateOk(vo);

    if(res == 1) {
      // 🚀 [실시간 로그 추가] AI 생성 성공 시 기록!
      adminService.insertSysLog("ai", "create", mid, "[" + vo.getAiName() + "] 새로운 AI를 창조했습니다.");
      return "redirect:/ai/aiList";
    }
    else return "redirect:/message/aiCreateNo";
  }

  // 3. 내가 만든 AI 목록을 보여주는 메서드 (기존 유지)
  @RequestMapping(value = "/aiList", method = RequestMethod.GET)
  public String aiListGet(HttpSession session, Model model) {
    String mid = (String) session.getAttribute("sMid");
    List<AiVO> vos = aiService.getAiList(mid);
    model.addAttribute("vos", vos);
    return "ai/aiList";
  }

  // 🦾 4. 선택한 AI와 대화하는 채팅방 페이지 (과거 기록 불러오기 로직 추가!)
  @RequestMapping(value = "/aiChat", method = RequestMethod.GET)
  public String aiChatGet(int idx, HttpSession session, Model model) {
    // 1. 세션에서 로그인 아이디 가져오기
    String mid = (String) session.getAttribute("sMid");

    // 2. AI 정보 가져오기 (기존 유지)
    AiVO vo = aiService.getAiChatInfo(idx);

    // 3. DB에서 과거 대화 기록(Chat Log) 싹 긁어오기 🦾
    List<AiChatVO> chatLogs = aiService.getAiChatLog(idx, mid);

    model.addAttribute("vo", vo);
    model.addAttribute("chatLogs", chatLogs); // 🦾 JSP로 과거 기록 전달!
    return "ai/aiChat";
  }

  // 🦾 5. AI 삭제 처리 엔진 (기존 유지)
  @RequestMapping(value = "/aiDelete", method = RequestMethod.GET)
  public String aiDeleteGet(int idx, HttpSession session) {
    // 🚀 삭제하기 전에 로그를 남기기 위해 정보를 미리 가져옴 (선택사항)
    AiVO vo = aiService.getAiChatInfo(idx);
    String mid = (String) session.getAttribute("sMid");

    aiService.setAiDelete(idx);

    // 🚀 [실시간 로그 추가] AI 삭제 시 기록!
    if(vo != null) {
      adminService.insertSysLog("ai", "delete", mid, "[" + vo.getAiName() + "] AI를 시스템에서 소멸시켰습니다.");
    }

    return "redirect:/ai/aiList";
  }

  // 🦾 6. 대화 내용 실시간 비동기 저장 처리 (비속어 필터 및 정지 로직 추가!)
  @ResponseBody
  @RequestMapping(value = "/aiChatSave", method = RequestMethod.POST)
  public String aiChatSavePost(AiChatVO vo, HttpSession session) { // 👈 세션 매개변수 똬악 추가!
    String mid = (String) session.getAttribute("sMid");

    // 🕵️‍♂️ [1단계] 비속어 포함 여부 똬악 검사!
    try {
      List<BadWordVO> badWordList = adminService.getBadWordList();
      if(BadWordFilterCommon.containsBadWord(vo.getUserMsg(), badWordList)) {
        // ⚠️ [2단계] DB에 경고 횟수 +1 하고 현재 횟수 가져오기
        int warningCount = memberService.setWarningCountPlus(mid);
  
        // 🚨 [3단계] 경고가 3회 이상이면 즉시 정지(Level 99) 처리!
        if(warningCount >= 3) {
          memberService.setMemberLevelStop(mid); // 활동 정지 등급으로 변경
          adminService.insertSysLog("member", "stop", mid, "비속어 3회 누적으로 활동이 강제 중단되었습니다.");
          return "stop"; // JSP에서 로그아웃 시킬 용도
        }
  
        adminService.insertSysLog("member", "warning", mid, "비속어 사용 감지 (누적:" + warningCount + "회)");
        return "warning:" + warningCount; // "warning:1" 이런식으로 리턴
      }
    } catch (Exception e) {
      System.out.println("BadWord filter error (possibly table missing): " + e.getMessage());
      // 테이블이 없거나 에러가 나도 채팅은 일단 진행되게 '통과' 처리! 🦾
    }

    // 비속어 없으면 정상 저장! 🦾
    aiService.setAiChatSave(vo);
    return "1";
  }

  @PostMapping(value = "/aiChat", produces = "application/json; charset=utf8")
  @ResponseBody
  public String aiChatPost(int aiIdx, String aiName, String userTitle, String persona, String backstory, String userMessage, 
          @RequestParam(value="fName", required=false) MultipartFile fName, HttpSession session) {
    String mid = (String) session.getAttribute("sMid");

    // 이미지 처리 (멀티모달용 Base64 변환) 🦾
    String mimeType = "";
    String base64Image = "";
    if(fName != null && !fName.isEmpty()) {
        try {
            mimeType = fName.getContentType();
            byte[] bytes = fName.getBytes();
            base64Image = Base64.getEncoder().encodeToString(bytes);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 캐릭터 설정을 프롬프트로 구성
    StringBuilder systemPrompt = new StringBuilder();
    systemPrompt.append(String.format(
        "[System 설정]\n너의 이름은 %s야. 사용자를 '%s'라고 불러줘. 너의 성격은 %s이고 배경은 %s이야.\n이 설정에 완벽하게 몰입해서 대답해줘.\n중요: 감정이나 행동, 표정을 묘사할 때는 반드시 **행동 묘사** 처럼 별표 두 개로 감싸서 표현해줘. (예: **환하게 웃으며** 안녕하세요!)\n\n", 
        aiName, userTitle, persona, backstory
    ));

    // 최근 대화 기록 5개 가져오기 (문맥 기억) 🦾
    List<AiChatVO> chatLogs = aiService.getAiChatLog(aiIdx, mid);
    if(chatLogs != null && !chatLogs.isEmpty()) {
      systemPrompt.append("[이전 대화 기록]\n");
      int startIdx = Math.max(0, chatLogs.size() - 5); // 최근 5개만
      for(int i = startIdx; i < chatLogs.size(); i++) {
        AiChatVO log = chatLogs.get(i);
        if(log.getUserMsg() != null && !log.getUserMsg().trim().isEmpty()) {
          systemPrompt.append("사용자: ").append(log.getUserMsg()).append("\n");
        }
        if(log.getAiMsg() != null && !log.getAiMsg().trim().isEmpty()) {
          systemPrompt.append(aiName).append(": ").append(log.getAiMsg()).append("\n");
        }
      }
      systemPrompt.append("\n");
    }

    systemPrompt.append("[현재 대화]\n사용자: ").append(userMessage).append("\n").append(aiName).append(":");

    // AI 전용 서비스에 요청 던지기 (이미지 데이터 포함) 🦾
    return aiService.getGeminiResponse(systemPrompt.toString(), mimeType, base64Image);
  }
  // 🎁 7. V2.0 실시간 선물하기 로직
  @ResponseBody
  @PostMapping("/aiGiftBuy")
  public String aiGiftBuyPost(int aiIdx, int price, int affinityBoost, String giftName, HttpSession session) {
    String mid = (String) session.getAttribute("sMid");

    // 0. 선물 제한 확인 (세션 기준, AI 1명당 최대 5번)
    Integer giftCount = (Integer) session.getAttribute("giftCount_" + aiIdx);
    if(giftCount == null) giftCount = 0;
    if(giftCount >= 5) return "limit_exceeded";

    // 1. 회원 포인트 확인
    com.spring.springGreen9.vo.MemberVO member = memberService.getMemberIdCheck(mid);
    if(member.getPoint() < price) return "lack_point";

    // 2. 포인트 차감 (setPointUpdate 메서드에 음수 전달)
    memberService.setPointUpdate(mid, -price);

    // 2-1. 선물 횟수 증가
    session.setAttribute("giftCount_" + aiIdx, giftCount + 1);

    // 3. AI 호감도 증가
    aiService.setAiAffinityUpdate(aiIdx, affinityBoost);

    // 4. 세션 최신화 및 로그 기록
    member = memberService.getMemberIdCheck(mid);
    session.setAttribute("sVO", member);
    adminService.insertSysLog("ai_gift", "buy", mid, aiIdx + "번 AI에게 [" + giftName + "] 선물 (호감도+" + affinityBoost + ")");

    return "success";
  }

  // 🌍 8. V2.0 AI 공개 여부 토글 (관리자가 공유소에서 삭제 시 제자리로 오도록 Referer 처리 추가)
  @GetMapping("/aiPublicToggle")
  public String aiPublicToggleGet(int idx, String isPublic, HttpServletRequest request) {
    aiService.setAiPublicUpdate(idx, isPublic);
    String referer = request.getHeader("Referer");
    if(referer != null && referer.contains("publicAiList")) {
      return "redirect:/ai/publicAiList";
    }
    return "redirect:/ai/aiList";
  }

  // 🌍 9. V2.0 공개 AI 공유소 리스트
  @GetMapping("/publicAiList")
  public String publicAiListGet(Model model) {
    List<AiVO> vos = aiService.getPublicAiList();
    model.addAttribute("vos", vos);
    return "ai/publicAiList";
  }
}