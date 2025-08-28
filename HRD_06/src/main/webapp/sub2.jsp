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
<script type="text/javascript" src="check.js"></script>
<body style="margin: 0px;">
	<%@ include file="header.jsp" %>
	<section style="display: flex; align-items: center; flex-direction: column;">
		<h3 style="text-align: center;">강사조회</h3>
		
		<form name="sub2Form" action="insert.jsp" onsubmit="sub2FormValid()">
			<table border="1">
				<tr>
					<td>수강월</td>
					<td><input type="text" name="resist_month">예)202203</td>
				</tr>
				<tr>
					<td>회원명</td>
					<td>
						<select name="c_name" onchange="sub2FormName()">
							<option value="">회원명</option>
							<option value="10001">홍길동</option>
							<option value="10002">장발장</option>
							<option value="10003">임꺽정</option>
							<option value="20001">성춘향</option>
							<option value="20002">이몽룡</option>
						</select>
					</td>
				</tr>
				<tr>
					<td>회원번호</td>
					<td><input type="text" name="c_no" readonly="readonly"></td>
				</tr>
				<tr>
					<td>강의장소</td>
					<td>
						<input type="radio" name="class_area" value="서울본원">서울본원
						<input type="radio" name="class_area" value="성남분원">성남분원
						<input type="radio" name="class_area" value="대전분원">대전분원
						<input type="radio" name="class_area" value="부산분원">부산분원
						<input type="radio" name="class_area" value="대구분원">대구분원
					</td>
				</tr>
				<tr>
					<td>강의명</td>
					<td>
						<select name="class_name" onchange="sub2FormName()">
							<option value="">강의신청</option>
							<option value="100000">초급반</option>
							<option value="200000">중급반</option>
							<option value="300000">고급반</option>
							<option value="400000">심화반</option>
						</select>
						<input style="display: none;" name="teacher_code">
					</td>
				</tr>
				<tr>
					<td>수강료</td>
					<td><input  type="text" name="tuition" readonly="readonly">원</td>
				</tr>
				<tr>
					<td colspan="2" align="center">
						<button type="submit">신청</button>
						<button onclick="sub2FormReset()">다시쓰기</button>
					</td>
				</tr>
			</table>
		</form>
	</section>
	<%@ include file="footer.jsp" %>
</body>
</html>