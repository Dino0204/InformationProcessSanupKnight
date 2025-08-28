<%@page import="DBPKG.Util"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>교과목 수정</title>
<script type="text/javascript" src="check.js"></script>
</head>
<body>
<jsp:include page="header.jsp"/>
<section style="position: fixed; top: 70px; left: 0px; width: 100%; height: 100%; background-color: lightgray">
<h1 style="text-align: center">교과목 수정</h1>
<form method="post" action="action.jsp" name="frm" style="display: flex; align-items: center; justify-content: center">
<input type="hidden" name="mode" value="modify">
<table border="1">
<%
request.setCharacterEncoding("UTF-8");
String id = request.getParameter("id");

try {
    Connection conn = Util.getConnection();
    String sql = "SELECT * FROM course_tbl WHERE id=?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, id);
    ResultSet rs = pstmt.executeQuery();

    if (rs.next()) {
        String lecturer = rs.getString("lecturer");
        String week = rs.getString("week");
        String start_hour = rs.getString("start_hour");
        String end_hour = rs.getString("end_hour");

        // 시간 형식 맞추기
        start_hour = String.format("%04d", Integer.parseInt(start_hour));
        end_hour = String.format("%04d", Integer.parseInt(end_hour));
%>
<tr>
   <td>과목코드</td>
   <td><input type="text" name="id" style="width: 100%" value="<%= id %>" readonly></td>
</tr>
<tr>
   <td>과목명</td>
   <td><input type="text" name="name" style="width: 100%" value="<%= rs.getString("name") %>"></td>
</tr>
<tr>
   <td>학점</td>
   <td><input type="text" name="credit" style="width: 100%" value="<%= rs.getString("credit") %>"></td>
</tr>
<tr>
   <td>담당 강사</td>
   <td>
   <select name="lecturer" style="width:100%">
     <option value="">담당 강사</option>
     <option value="1" <%= "1".equals(lecturer) ? "selected" : "" %>>김교수</option>
     <option value="2" <%= "2".equals(lecturer) ? "selected" : "" %>>이교수</option>
     <option value="3" <%= "3".equals(lecturer) ? "selected" : "" %>>박교수</option>
     <option value="4" <%= "4".equals(lecturer) ? "selected" : "" %>>유교수</option>
     <option value="5" <%= "5".equals(lecturer) ? "selected" : "" %>>최교수</option>
     <option value="6" <%= "6".equals(lecturer) ? "selected" : "" %>>임교수</option>
   </select>
   </td>
</tr>
<tr>
   <td>요일</td>
   <td>
     <input type="radio" name="week" value="1" <%= "1".equals(week) ? "checked" : "" %>>월
     <input type="radio" name="week" value="2" <%= "2".equals(week) ? "checked" : "" %>>화
     <input type="radio" name="week" value="3" <%= "3".equals(week) ? "checked" : "" %>>수
     <input type="radio" name="week" value="4" <%= "4".equals(week) ? "checked" : "" %>>목
     <input type="radio" name="week" value="5" <%= "5".equals(week) ? "checked" : "" %>>금
   </td>
</tr>
<tr>
   <td>시작시간</td>
   <td><input type="text" name="start_hour" style="width: 100%" value="<%= start_hour %>"></td>
</tr>
<tr>
   <td>종료시간</td>
   <td><input type="text" name="end_hour" style="width: 100%" value="<%= end_hour %>"></td>
</tr>
<tr>
  <td colspan="2">
  <input type="button" value="수정" onclick="modify()">
  <input type="button" value="취소" onclick="res()">
  </td>
</tr>
<%
    } else {
        out.println("<tr><td colspan='2'>해당 과목을 찾을 수 없습니다.</td></tr>");
    }
} catch (Exception e) {
    e.printStackTrace();
    out.println("<tr><td colspan='2'>오류가 발생했습니다. 관리자에게 문의하세요.</td></tr>");
}
%>
</table>
</form>
</section>
<jsp:include page="footer.jsp"/>
</body>
</html>
