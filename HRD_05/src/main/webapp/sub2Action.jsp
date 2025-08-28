<%@page import="exam.CarDAO"%>
<%@page import="exam.DriveDTO"%>
<%@page import="exam.CarDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	
	DriveDTO dto = new DriveDTO();
	
	dto.setDrv_date(request.getParameter("drv_date"));
	dto.setCar_no(request.getParameter("car_no"));
	dto.setDrv_start(Integer.parseInt(request.getParameter("drv_start")));
	dto.setDrv_end(Integer.parseInt(request.getParameter("drv_end")));
	dto.setDept_code(request.getParameter("dept_code"));
	dto.setDrv_money(Integer.parseInt(request.getParameter("drv_money")));
	
	CarDAO dao = new CarDAO();
	dao.insertDrive(dto);
	
	response.sendRedirect("index.jsp");

	
%>