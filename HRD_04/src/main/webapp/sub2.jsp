<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
		<h3 style="text-align: center;">교과목 추가</h3>
		<form method="post"  name="sub2Form" action="insert.jsp">
			<table border="1">
				<tr>
					<th>과목코드</th>
					<td><input name="c_id"  type="text"></td>
				</tr>
				<tr>
					<th>과목명</th>
					<td><input name="c_name"  type="text"></td>
				</tr>
				<tr>
					<th>학점</th>
					<td><input name="credit" type="text"></td>
				</tr>
				<tr>
					<th>담당강사</th>
					<td>
						<select name="l_id">	
						    <option>--담당강사 선택--</option>
						    <option value="1" >김교수</option>
						    <option value="2" >이교수</option>
						    <option value="3" >박교수</option>
						    <option value="4" >우교수</option>
						    <option value="5" >최교수</option>
						    <option value="6" >임교수</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>요일</th>
						<td>
							<input name="week" type="radio"  value="1" >월
							<input name="week" type="radio"  value="2" >화
							<input name="week" type="radio"  value="3" >수
							<input name="week" type="radio"  value="4" >목
							<input name="week" type="radio"  value="5" >금
						</td>
				</tr>
				<tr>
					<th>시작 시간</th>
					<td><input name="start_hour" type="text"></td>
				</tr>
				<tr>
					<th>종료 시간</th>
					<td><input name="end_hour" type="text"></td>
				</tr>
				<tr>
					<td colspan="2" align="center">
						<button type="submit">추가</button>
						<button>삭제</button>
					</td>
				</tr>
			</table>
		</form>
	</section>
	<%@ include file="footer.jsp"%>
</body>
</html>