<%@page import="exam.MemberDAO"%>
<%@page import="exam.MemberDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("UTF-8");
	String c_id = request.getParameter("c_id");
	String c_name = request.getParameter("c_name");
	int credit = Integer.parseInt(request.getParameter("credit"));
	String l_id = request.getParameter("l_id");
	int week = Integer.parseInt(request.getParameter("week"));
	int start_hour = Integer.parseInt(request.getParameter("start_hour"));
	int end_hour = Integer.parseInt(request.getParameter("end_hour"));
	
	MemberDTO dto = new MemberDTO();
	dto.setC_id(c_id);
    dto.setC_name(c_name);
    dto.setCredit(credit);
    dto.setL_id(l_id);
    dto.setWeek(week);
    dto.setStart_hour(start_hour);
    dto.setEnd_hour(end_hour);
    
    MemberDAO dao = new MemberDAO();
   	dao.insertLecture(dto);
   	
   	response.sendRedirect("sub1.jsp");
	

%>