package com.spring.springGreen9.service;

import java.util.List;

import com.spring.springGreen9.vo.MemberVO;

public interface MemberService {
    // 아이디 중복체크를 위한 메서드 정의
    public MemberVO getMemberIdCheck(String mid);

    // 회원가입 처리를 위한 메서드 정의
    public int setMemberJoinOk(MemberVO vo);
    
    // 회원가입 처리를 위한 메서드 정의
    public int memberNickCheck(MemberVO vo);

		public MemberVO getMemberNickCheck(String nickName);
		
		// 기존 인터페이스에 로그인 체크 메서드 추가
		public MemberVO getMemberLoginCheck(String mid, String pwd);

		public int setMemberUpdateOk(MemberVO vo);

		public List<MemberVO> getMemberList();

		public void setMemberDelete(int idx);

		public void setMemberRestore(int idx);

		public MemberVO getMemberIdxCheck(int idx);

		public int setMemberAdminUpdate(MemberVO vo);

		public int setWarningCountPlus(String mid);

		public void setMemberLevelStop(String mid);

		public void setMemberPardon(int idx);
		
		public void setPointUpdate(String mid, int point);
}
