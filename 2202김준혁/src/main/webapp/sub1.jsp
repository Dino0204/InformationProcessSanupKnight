<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>sub1</title>
<script type="text/javascript" src="check.js"></script>
</head>
<body>
	<jsp:include page="header.jsp" />
	<jsp:include page="nav.jsp" />
	<section>
		<div align="center">
			<h3>식품별 영양 성분 등록</h3>
			<form method="post" name="sub1Form">
				<table border="1">
					<tr>
						<th>식품 코드</th>
						<td><input type="text" name="foodcode"></td>
					</tr>
					<tr>
						<th>식품명</th>
						<td><input type="text" name="foodname"></td>
					</tr>
					<tr>
						<th>업체명</th>
						<td><input type="text" name="company"></td>
					</tr>
					<tr>
						<th>품목 유형</th>
						<td><select name="item">
								<option value="과자">과자</option>
								<option value="빵류">빵류</option>
								<option value="과채주스">과채주스</option>
						</select></td>
					</tr>
					<tr>
						<th>소비기한</th>
						<td><input type="number" name="deadline"></td>
					</tr>
					<tr>
						<td colspan="2" align="center"><input type="button"
							value="등록" onclick="fnSub1FormCheck()" /></td>
					</tr>
				</table>
			</form>
		</div>
	</section>
	<jsp:include page="footer.jsp" />
</body>
</html>