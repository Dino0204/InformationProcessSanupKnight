<%@page import="exam.TeacherDAO"%>
<%@page import="exam.ClassDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	
	ClassDTO dto = new ClassDTO();
	
	dto.setResist_month(request.getParameter("resist_month"));
	dto.setC_no(request.getParameter("c_no"));
	dto.setClass_area(request.getParameter("class_area"));
	dto.setTuition(Integer.parseInt(request.getParameter("tuition")));
	dto.setTeacher_code(request.getParameter("teacher_code"));

	TeacherDAO dao = new TeacherDAO();
	dao.insertClass(dto);
	
	response.sendRedirect("index.jsp");
%>