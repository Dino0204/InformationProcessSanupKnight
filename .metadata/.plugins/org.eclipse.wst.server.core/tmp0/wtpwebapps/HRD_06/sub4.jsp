 <%@page import="exam.NewTeacherDTO"%>
<%@page import="java.util.List"%>
<%@page import="exam.TeacherDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	TeacherDAO dao = new TeacherDAO();
	List<NewTeacherDTO> list = dao.getTeacherInfoList();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body style="margin: 0px;">
	<%@ include file="header.jsp" %>
	<section style="display: flex; align-items: center; flex-direction: column;">
		<h3 style="text-align: center;">강사조회</h3>
		<table border="1">
			<tr>
				<th>강사코드</th>
				<th>강의명</th>
				<th>강사명</th>
				<th>총매출</th>
			</tr>
			<%for(NewTeacherDTO dto : list){ %>
			<tr>
				<td><%=dto.getTeacher_code() %></td>
				<td><%=dto.getTeacher_name() %></td>
				<td><%=dto.getClass_name() %></td>
				<td>₩<%=dto.getTuition_total() %></td>
			</tr>
			<%} %>
		</table>
		
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>