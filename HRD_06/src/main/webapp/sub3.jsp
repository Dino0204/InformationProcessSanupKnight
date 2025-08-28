<%@page import="java.util.List"%>
<%@page import="exam.TeacherDAO"%>
<%@page import="exam.TeacherDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	TeacherDAO dao = new TeacherDAO();
	List<TeacherDTO> list = dao.getTeacherList();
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
				<th>강사명</th>
				<th>강의명</th>
				<th>수강료</th>
				<th>강사자격취득일</th>	
			</tr>
			<%for(TeacherDTO dto : list){ %>
			<tr>
				<td><%=dto.getTeacher_code() %></td>
				<td><%=dto.getTeacher_name() %></td>
				<td><%=dto.getClass_name() %></td>
				<td>₩<%=dto.getFormattedClass_price() %></td>
				<td><%=dto.getFormattedResist_date() %></td>
			</tr>
			<%} %>
		</table>
		
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>