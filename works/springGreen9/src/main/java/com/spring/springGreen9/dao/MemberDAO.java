package com.spring.springGreen9.dao;

import java.util.List;

import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import com.spring.springGreen9.vo.MemberVO;

@Repository
public interface MemberDAO {

	MemberVO getMemberIdCheck(@Param("mid")String mid);

	int setMemberJoinOk(@Param("vo")MemberVO vo);

	int memberNickCheck(@Param("vo")MemberVO vo);

	MemberVO getMemberNickCheck(@Param("nickName")String nickName);

	MemberVO getMemberLoginCheck(@Param("mid")String mid,@Param("pwd") String pwd);

	int setMemberUpdateOk(@Param("vo")MemberVO vo);

	void setPointUpdate(@Param("mid") String mid, @Param("point") int point);

	List<MemberVO> getMemberList();

	void setMemberDelete(@Param("idx")int idx);

	void setMemberRestore(@Param("idx")int idx);

	MemberVO getMemberIdxCheck(@Param("idx")int idx);

	int setMemberAdminUpdate(@Param("vo")MemberVO vo);

	int setWarningCountPlus(@Param("mid")String mid);

	void setMemberLevelStop(@Param("mid")String mid);

	void setMemberPardon(@Param("idx")int idx);

}