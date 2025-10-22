package com.ict.jsp.repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ict.jsp.vo.JspCustVO;
import com.ict.jsp.vo.JspHelpVO;


@Repository
public class JspDAO {
	@Autowired
	private SqlSessionTemplate sessionTemplate;
	
	public List<JspCustVO> getCustList() {
		try {
			return sessionTemplate.selectList( "jsp.custlist" );
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	
	public List<JspCustVO> getCustList(int limit, int offset) {
		try {
			Map<String, Integer> map = new HashMap<String, Integer>();
			map.put("limit", limit);
			map.put("offset", offset);
			return sessionTemplate.selectList("jsp.page", map);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	

	public int getTotalCount() {
		try {
			return sessionTemplate.selectOne("jsp.count");
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
	
	public List<JspHelpVO> getHelpList() {
		try {
			return sessionTemplate.selectList( "jsp.helplist" );
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	
	public int getMembersSignUpOk(JspCustVO custVO) {
		try {
			return sessionTemplate.insert( "jsp.signup", custVO );
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
	public JspCustVO getCustLogin(JspCustVO custVO) {
		try {
			return sessionTemplate.selectOne( "jsp.login", custVO );
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
}//class end
