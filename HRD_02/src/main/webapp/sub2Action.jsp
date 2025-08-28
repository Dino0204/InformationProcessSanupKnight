<%@page import="exam.StudentDAO"%>
<%@page import="exam.InsertDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("utf-8");
InsertDTO dto = new InsertDTO();
dto.setStuid(request.getParameter("stuid"));
dto.setSubcode(request.getParameter("subcode"));
dto.setMidscore(Integer.parseInt(request.getParameter("midscore")));
dto.setFinalscore(Integer.parseInt(request.getParameter("finalscore")));
dto.setAttend(Integer.parseInt(request.getParameter("attend")));
dto.setEtc(Integer.parseInt(request.getParameter("etc")));

StudentDAO dao = new StudentDAO();
dao.insertSub2(dto);

out.println("<script>location.href='sub2.jsp'</script>");
%>
