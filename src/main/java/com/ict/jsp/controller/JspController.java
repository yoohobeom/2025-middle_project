package com.ict.jsp.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.ict.common.Paging;
import com.ict.jsp.service.JspService;
import com.ict.jsp.vo.JspCustVO;
import com.ict.jsp.vo.JspHelpVO;

@Controller
public class JspController {
	@Autowired
	private Paging paging;
	
	@Autowired
	private JspService jspService;
	
	@Autowired
	private PasswordEncoder passwordEncoder;
	
	
	// 밑에 login 코드 있음
	@GetMapping("/membersLoginForm")
	public ModelAndView getMembersLoginForm() {
		return new ModelAndView("members/loginForm");
	}
	
	@GetMapping("/membersFindIdForm")
	public ModelAndView getMembersFindIdForm() {
		return new ModelAndView("members/findIdForm");
	}
	
	@GetMapping("/membersFindPwForm")
	public ModelAndView getMembersFindPwForm() {
		return new ModelAndView("members/findPwForm");
	}
	
  // code 수정함
	@GetMapping("/membersSignUpForm")
	public ModelAndView getMembersSginUpForm() {
		try {
			return new ModelAndView("members/signUpForm");
		} catch (Exception e) {
			e.printStackTrace();
			return new ModelAndView( "/error" );
		}
	}
	              // /signup 으로 수정
	@PostMapping( "/signup" )
	public ModelAndView getMembersSignUpOk( JspCustVO custVO ) {
		try {
			custVO.setT_pw( passwordEncoder.encode( custVO.getT_pw() ) );
			int result = jspService.getMembersSignUpOk( custVO );
			return new ModelAndView( "redirect:/membersLoginForm" ); // redirect:/membersLoginForm 수정 
		} catch (Exception e) {
			e.printStackTrace();
			return new ModelAndView( "/error" );
		}
	}
	
	
	@GetMapping("/goToHome")
	public ModelAndView goToHome() {
		return new ModelAndView("/index");
	}
	
	@GetMapping("/goMypage")
	public ModelAndView goMypage() {
		return new ModelAndView("mypage/mypage");
	}
	
	@GetMapping("/goMypageHelp")
	public ModelAndView goMypageHelp() {
		return new ModelAndView("mypage/mypagehelp");
	}
	
	@GetMapping("/goMypageModal")
	public ModelAndView goMypageHelpModal() {
		return new ModelAndView("mypage/mypagemodal");
	}
	// cust list 불러오기
	
	@GetMapping("/goAdmin")
	public ModelAndView goAdmin(HttpServletRequest request) {
		try {
			ModelAndView mv = new ModelAndView();
			
			// 1. 게시물의 수 
			int count = jspService.getTotalCount();
			paging.setTotalRecord(count);
			
			// 2. 게시물의 수를 가지고 전체 페이지의 수
			if(paging.getTotalRecord() <= paging.getNumPerPage()) {
				paging.setTotalPage(1);
			}else {
				paging.setTotalPage(paging.getTotalRecord() / paging.getNumPerPage());
				if(paging.getTotalRecord() % paging.getNumPerPage() != 0) {
					paging.setTotalPage(paging.getTotalPage() + 1);
				}
			}
			
			// 3. cPage 파라미터를 받아서 현재 페이지 처리 
			String cPage = request.getParameter("cPage");
			if(cPage == null) {
				paging.setNowPage(1);
			}else {
				paging.setNowPage(Integer.parseInt(cPage));
			}
			
			// 4. nowPage을 기준으로 필요한 게시물 계산 (limit, offset)
			paging.setOffset(paging.getNumPerPage() * (paging.getNowPage()-1));
			
			// 5. 시작 블록 과 끝 블록 구하기 
			paging.setBeginBlock((int)(((paging.getNowPage()-1)/paging.getPagePerBlock())*paging.getPagePerBlock()+1));
			paging.setEndBlock(paging.getBeginBlock() + paging.getPagePerBlock()-1);
			
			// 6. 주의 사항
			// endBlock(3,6,9,12 => pagePerBlock이 3 이므로 )
			// 실제 totalPage는 3,6,9,12 로 끝나지 않은 경우가 많다 => endBlock를 실제 totalPage로 변경
			if(paging.getEndBlock() >= paging.getTotalPage()) {
				paging.setEndBlock(paging.getTotalPage());
			}
			
			// 7. DB에서 필요한 만큼 게시물 가져오기 
			List<JspCustVO> list = jspService.getCustList(paging.getNumPerPage(), paging.getOffset());
			
			mv.addObject( "list", list );
			mv.addObject("paging", paging);
			mv.setViewName( "admin/admin" );
			return mv;
		} catch (Exception e) {
			System.out.println( e );
			return new ModelAndView( "/error" );
		}
	}
	
	@GetMapping("/goAdminHelp")
	public ModelAndView goAdminHelp() {
		try {
			ModelAndView mv = new ModelAndView();
			List<JspHelpVO> list = jspService.getHelpList();
			mv.addObject( "list", list );
			mv.setViewName( "admin/adminhelp" );
			return mv;
		} catch (Exception e) {
			e.printStackTrace();
			return new ModelAndView( "/error" );
		}		
	}
	
	@GetMapping("/goAdminModal")
	public ModelAndView goAdminHelpModal() {
		return new ModelAndView("admin/adminmodal");
	}
	
  // edited for passwordEncoder [start]
	
	@RequestMapping( "/signin" )      // /signin 수정
	public ModelAndView login( JspCustVO cvo, HttpSession session ) { // 맞게 edit 하세요
		try {
			ModelAndView mv = new ModelAndView();
			JspCustVO custVO = jspService.getCustLogin( cvo );
			System.out.println(custVO +"null  나오냐?");
			if( custVO == null ) {
				// 로그인 실패
				mv.addObject( "loginchk", "fail" );
				mv.setViewName( "members/loginForm" ); // 맞게 edit 하세요
				return mv;
			}else {
				// 비밀번호 검사
				if( passwordEncoder.matches( cvo.getT_pw(), custVO.getT_pw() ) ) {
					// 로그인 성공 => session 에 저장
					session.setAttribute( "loginchk", "ok" );
					// admin 구분
					// id 말고 admin 구분 키 맞게 edit 하세요
					if( custVO.getT_id().equals( "admin" ) ) {
						session.setAttribute( "admin", "ok" );
					}
					session.setAttribute( "custVO", custVO );
					mv.setViewName( "/index" ); // 맞게 edit 하세요
					return mv;
				}else {
					mv.addObject( "loginchk", "fail" );
					mv.setViewName( "members/loginForm" ); // 맞게 edit 하세요
					return mv;
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
			return new ModelAndView( "/error" );
		}
	}
	
  // edited for passwordEncoder [end]
}//class end
