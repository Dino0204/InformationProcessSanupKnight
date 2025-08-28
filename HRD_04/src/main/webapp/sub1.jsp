<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="exam.MemberDAO"%>
<%@page import="exam.MemberDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
MemberDAO dao = new MemberDAO();
List<MemberDTO> list = dao.getLectureList();
SimpleDateFormat sdf = new SimpleDateFormat("HH시 MM분");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="header.jsp"%>
	<%@ include file="nav.jsp"%>
	<section
		style="display: flex; flex-direction: column; align-items: center;">
		<h3 style="text-align: center;">교과목 목록</h3>
		<table border="1" style="width: 80%">
			<tr>
				<th>과목코드</th>
				<th>과목명</th>
				<th>학점</th>
				<th>담당강사</th>
				<th>요일</th>
				<th>시작시간</th>
				<th>종료시간</th>
				<th>삭제</th>
			</tr>
			<%
			for (MemberDTO dto : list) {
			%>
			<tr align="center">
				<td><a href="sub1Action.jsp?c_id=<%=dto.getC_id()%>"><%=dto.getC_id()%></a></td>
				<td><%=dto.getC_name()%></td>
				<td><%=dto.getCredit()%></td>
				<td><%=dto.getL_id()%></td>
				<td><%=dto.getFormattedWeek()%></td>
				<td><%=dto.getFormattedStartHour()%></td>
				<td><%=dto.getFormattedEndHour()%></td>
				<td><a href="delete.jsp?c_id=<%=dto.getC_id()%>">삭제</a></td>
			</tr>
			<%
			}
			%>
		</table>
	</section>
	<%@ include file="footer.jsp"%>
</body>
</html>