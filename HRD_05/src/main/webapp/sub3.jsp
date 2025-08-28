<%@page import="java.util.List"%>
<%@page import="exam.DriveDTO"%>
<%@page import="exam.CarDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	CarDAO dao = new CarDAO();
	List<DriveDTO> list = dao.getDriveList();
 %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body style="margin: 0px;">
	<%@ include file="header.jsp" %>
	<section style="padding: 20px; display: flex; align-items: center; flex-direction: column;">
		<h3 style="text-align: center;">주행내역조회</h3>
		<form name="sub2Form"  action="sub2Action.jsp" method="post" style="width: 80%">
			<table border="1" style="width: 100%">
				<tr>
					<th>주행일자</th>
					<th>차량번호</th>
					<th>모델</th>
					<th>출발Km</th>
					<th>도착Km</th>
					<th>부서코드</th>
					<th>주유금액</th>
				</tr>
				<%for(DriveDTO dto : list){ %>
				<tr>
					<td><%=dto.getFormattedDrv_date() %></td>
					<td><%=dto.getCar_no() %></td>
					<td><%=dto.getCar_model() %></td>
					<td><%=dto.getFormattedDrv_start() %></td>
					<td><%=dto.getFormattedDrv_end() %></td>
					<td><%=dto.getFormattedDept_code() %></td>
					<td>₩<%=dto.getFormattedDrv_money() %></td>
				</tr>
				<%} %>
			</table>
		</form>
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>