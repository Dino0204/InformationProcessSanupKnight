<%@page import="exam.MemberDTO"%>
<%@page import="exam.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	String c_id = request.getParameter("c_id");
	MemberDAO dao = new MemberDAO();
	MemberDTO dto = dao.getLecture(c_id);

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
		<h3 style="text-align: center;">교과목 수정</h3>
		<form name="sub1ActionForm" method="post" action="update.jsp">
			<table border="1">
				<tr>
					<th>과목코드</th>
					<td><input name="c_id" type="text" value="<%=dto.getC_id()%>" readonly="readonly"></td>
				</tr>
				<tr>
					<th>과목명</th>
					<td><input name="c_name" type="text" value="<%=dto.getC_name()%>"></td>
				</tr>
				<tr>
					<th>학점</th>
					<td><input name="credit"  type="text" value="<%=dto.getCredit()%>"></td>
				</tr>
				<tr>
					<th>담당강사</th>
					<td>
						<select name="l_id">	
						    <option>--담당강사 선택--</option>
						    <option value="1" <%= "1".equals(dto.getL_id()) ? "selected" : "" %> >김교수</option>
						    <option value="2" <%= "2".equals(dto.getL_id()) ? "selected" : "" %> >이교수</option>
						    <option value="3" <%= "3".equals(dto.getL_id()) ? "selected" : "" %> >박교수</option>
						    <option value="4" <%= "4".equals(dto.getL_id()) ? "selected" : "" %> >우교수</option>
						    <option value="5" <%= "5".equals(dto.getL_id()) ? "selected" : "" %> >최교수</option>
						    <option value="6" <%= "6".equals(dto.getL_id()) ? "selected" : "" %> >임교수</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>요일</th>
					<td>
						<input name="week" type="radio"  value="1" <%= dto.getWeek() == 1 ?  "checked" : "" %>>월
						<input name="week" type="radio"  value="2" <%= dto.getWeek() == 2 ?  "checked" : "" %>>화
						<input name="week" type="radio"  value="3" <%= dto.getWeek() == 3 ?  "checked" : "" %>>수
						<input name="week" type="radio"  value="4" <%= dto.getWeek() == 4 ?  "checked" : "" %>>목
						<input name="week" type="radio"  value="5" <%= dto.getWeek() == 5 ?  "checked" : "" %>>금
					</td>
				</tr>
				<tr>
					<th>시작 시간</th>
					<td><input name="start_hour" type="text" value="<%=dto.getStart_hour()%>"></td>
				</tr>
				<tr>
					<th>종료 시간</th>
					<td><input name="end_hour" type="text" value="<%=dto.getEnd_hour()%>"></td>
				</tr>
				<tr>
					<td colspan="2" align="center">
						<button type="submit">수정</button>
						<button>취소</button>
					</td>
				</tr>
			</table>
		</form>
	</section>
	<%@ include file="footer.jsp"%>
</body>
</html>