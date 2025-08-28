<%@page import="exam.MemberDTO"%>
<%@page import="java.util.List"%>
<%@page import="exam.TeacherDAO"%>
<%@page import="exam.TeacherDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	TeacherDAO dao = new TeacherDAO();
	List<MemberDTO> list = dao.getMemberInfoList();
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
		<h3 style="text-align: center;">회원정보조회</h3>
		<table border="1" width="80%">
			<tr>
				<th>수강월</th>
				<th>회원번호</th>
				<th>회원명</th>
				<th>강의명</th>
				<th>강의장소</th>
				<th>수강료</th>
				<th>등급</th>
			</tr>
			<%for(MemberDTO dto : list){ %>
			<tr>
				<td><%=dto.getResist_month()%></td>
				<td><%=dto.getC_no()%></td>
				<td><%=dto.getC_name()%></td>
				<td><%=dto.getClass_name()%></td>
				<td><%=dto.getClass_area()%></td>
				<td><%=dto.getTuition()%></td>
				<td><%=dto.getGrade()%></td>
			</tr>
			<%} %>
		</table>
		
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>