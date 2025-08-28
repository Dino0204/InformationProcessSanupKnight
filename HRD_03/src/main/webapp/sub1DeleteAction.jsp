<%@page import="exam.ProjectDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
request.setCharacterEncoding("utf-8");
String teacher_code = request.getParameter("teacher_code");

ProjectDAO dao = new ProjectDAO();
dao.deleteSub1(teacher_code);

out.println("<script>location.href = 'sub1.jsp';</script>");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>