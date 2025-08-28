<%@page import="exam.DeptDTO"%>
<%@page import="java.util.List"%>
<%@page import="exam.CarDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
CarDAO dao = new CarDAO();
List<DeptDTO> list = dao.getDeptTotalList();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body style="margin: 0px;">
	<%@ include file="header.jsp"%>
	<section style="padding: 20px; display: flex; align-items: center; flex-direction: column;">
		<h3 style="text-align: center;">(부서별)주행통계</h3>
		<table border="1" style="width: 50%">
			<tr>
				<th>부서코드</th>
				<th>부서명</th>
				<th>총운행거리</th>
				<th>총주유금액</th>
			</tr>
			<%
			for (DeptDTO dto : list) {
			%>
			<tr>
				<td><%=dto.getDept_code()%></td>
				<td><%=dto.getDept_name()%></td>
				<td><%=dto.getDrv_total()%></td>
				<td>₩<%=dto.getTotal_money()%></td>
			</tr>
			<%
			}
			%>
		</table>
	</section>
	<%@ include file="footer.jsp"%>
</body>
</html>