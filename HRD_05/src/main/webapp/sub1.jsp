<%@page import="java.util.List"%>
<%@page import="exam.CarDAO"%>
<%@page import="exam.CarDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	CarDAO dao = new CarDAO();
	List<CarDTO> list = dao.getCarList();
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
		<h3 style="text-align: center;">차량조회</h3>
		<table border="1" style="width: 50%">
			<tr>
				<th>차량번호</th>
				<th>모델</th>
				<th>제조사</th>
				<th>구매일</th>
			</tr>
			<%
			for (CarDTO dto : list) {
			%>
			<tr>
				<td><%=dto.getCar_no()%></td>
				<td><%=dto.getCar_model()%></td>
				<td><%=dto.getCar_company()%></td>
				<td><%=dto.getFormattedCar_date()%></td>
			</tr>
			<%
			}
			%>
		</table>
	</section>
	<%@ include file="footer.jsp"%>
</body>
</html>