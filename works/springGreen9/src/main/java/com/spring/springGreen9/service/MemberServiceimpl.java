package com.spring.springGreen9.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.spring.springGreen9.dao.MemberDAO;
import com.spring.springGreen9.vo.MemberVO;

@Service
public class MemberServiceimpl implements MemberService {

	@Autowired
	MemberDAO memberDAO;
	
	@Autowired
	BCryptPasswordEncoder passwordEncoder;
	
	@Override
	public MemberVO getMemberIdCheck(String mid) {
		return memberDAO.getMemberIdCheck(mid);
	}

	@Override
	public int setMemberJoinOk(MemberVO vo) {
		// ⭐ [로그 추가] 콘솔창에서 암호화가 실제로 일어나는지 눈으로 확인하자! 🦾
		System.out.println("===> 서비스 진입! 원래 비번: " + vo.getPwd());
		
		vo.setPwd(passwordEncoder.encode(vo.getPwd()));
		
		System.out.println("===> 암호화 완료! 변신 비번: " + vo.getPwd());
		
		return memberDAO.setMemberJoinOk(vo);
	}

	@Override
	public int memberNickCheck(MemberVO vo) {
		return memberDAO.memberNickCheck(vo);
	}

	@Override
	public MemberVO getMemberNickCheck(String nickName) {
		return memberDAO.getMemberNickCheck(nickName);
	}

	@Override
	public MemberVO getMemberLoginCheck(String mid, String pwd) {
		return memberDAO.getMemberLoginCheck(mid, pwd);
	}

	@Override
	public int setMemberUpdateOk(MemberVO vo) {
		return memberDAO.setMemberUpdateOk(vo);
	}

	@Override
	public List<MemberVO> getMemberList() {
		return memberDAO.getMemberList();
	}

	@Override
	public void setMemberDelete(int idx) {
		memberDAO.setMemberDelete(idx);
	}

	@Override
	public void setMemberRestore(int idx) {
		memberDAO.setMemberRestore(idx);
	}

	@Override
	public MemberVO getMemberIdxCheck(int idx) {
		return memberDAO.getMemberIdxCheck(idx);
	}

	@Override
	public int setMemberAdminUpdate(MemberVO vo) {
		return memberDAO.setMemberAdminUpdate(vo);
	}

	@Override
  public int setWarningCountPlus(String mid) {
    // 1. 여기서 에러 안 나! 리턴되는 int(성공 횟수)를 그냥 안 받고 무시하는 거야. 🦾
    memberDAO.setWarningCountPlus(mid); 
    
    // 2. 그다음 DB에서 최신 데이터를 똬악 읽어오는 거지.
    MemberVO vo = memberDAO.getMemberIdCheck(mid); 
    
    // 3. 컨트롤러가 원하는 '진짜 경고 횟수'를 돌려준다!
    return vo.getWarning(); 
  }

	@Override
	public void setMemberLevelStop(String mid) {
					memberDAO.setMemberLevelStop(mid);
	}

	@Override
	public void setMemberPardon(int idx) {
		memberDAO.setMemberPardon(idx);
	}

	@Override
	public void setPointUpdate(String mid, int point) {
		memberDAO.setPointUpdate(mid, point);
	}

}