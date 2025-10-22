package com.ict.jsp.service;

import java.util.List;

import com.ict.jsp.vo.JspCustVO;
import com.ict.jsp.vo.JspHelpVO;

public interface JspService {
	//
	public List<JspCustVO> getCustList();
	
	//
	public List<JspCustVO> getCustList(int limit, int offset);
	
	//
	public int getTotalCount();
	
	//
	public List<JspHelpVO> getHelpList();

	//
	public int getMembersSignUpOk( JspCustVO custVO );
	
	//
	public JspCustVO getCustLogin( JspCustVO custVO );

}//class end
