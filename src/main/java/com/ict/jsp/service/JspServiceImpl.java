package com.ict.jsp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ict.jsp.repository.JspDAO;
import com.ict.jsp.vo.JspHelpVO;
import com.ict.jsp.vo.JspCustVO;

@Service
public class JspServiceImpl implements JspService {
	@Autowired
	private JspDAO jspDAO;
	@Override
	public List<JspCustVO> getCustList() {
		try {
			List<JspCustVO> list = jspDAO.getCustList();
			return list;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	
	@Override
	public List<JspCustVO> getCustList(int limit, int offset) {
		try {
			List<JspCustVO> list = jspDAO.getCustList(limit,offset);
			return list;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	
	@Override
	public int getTotalCount() {
		try {
			int result = jspDAO.getTotalCount();
			return result;
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
	
	@Override
	public List<JspHelpVO> getHelpList() {
		try {
			List<JspHelpVO> list = jspDAO.getHelpList();
			return list;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	@Override
	public int getMembersSignUpOk(JspCustVO custVO) {
		try {
			return jspDAO.getMembersSignUpOk( custVO );
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
	@Override
	public JspCustVO getCustLogin(JspCustVO custVO) {
		try {
			JspCustVO jspCustVO = jspDAO.getCustLogin( custVO );
			return jspCustVO;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
}//class end
