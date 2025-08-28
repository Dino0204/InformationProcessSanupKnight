<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<script type="text/javascript" src="check.js"></script>
<body style="margin: 0px;">
	<%@ include file="header.jsp" %>
	<section style="padding: 20px; display: flex; align-items: center; flex-direction: column;">
		<h3 style="text-align: center;">주행내역등록</h3>
		<form name="sub2Form"  action="sub2Action.jsp" method="post"  onsubmit="sub2FormValid()">
			<table border="1">
				<tr>
					<th>주행일자</th>
					<td><input name="drv_date" type="text">2023년01월01일 예)20230101</td>
				</tr>
				<tr>
					<th>차량번호</th>
					<td><input name="car_no" type="text">예)10가0001</td>
				</tr>
				<tr>
					<th>출발Km</th>
					<td><input name="drv_start" type="text">km</td>
				</tr>
					<tr>
					<th>도착Km</th>
					<td><input name="drv_end" type="text">km</td>
				</tr>
				<tr>
					<th>부서코드</th>
					<td>
						<select name="dept_code">
							<option value="">부서</option>
							<option value="10">[10]영업부</option>
							<option value="20">[20]총무부</option>
							<option value="30">[30]구매부</option>
							<option value="40">[40]개발부</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>주유금액</th>
					<td><input name="drv_money" type="text">원</td>
				</tr>
				<tr>
				<td colspan="2" align="center">
					<button type="submit">주행내역등록</button>
					<button type="button"  onclick="sub2FormReset()">다시쓰기</button>
				</td>
				</tr>
			</table>
		</form>
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>