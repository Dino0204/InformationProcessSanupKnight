<%@page import="exam.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // 1. 목록 페이지에서 보낸 c_id 파라미터를 받습니다.
    String c_id = request.getParameter("c_id");

    // 2. DAO 객체를 생성하고, 수정된 deleteLecture 메소드를 호출합니다.
    MemberDAO dao = new MemberDAO();
    dao.deleteLecture(c_id);

    // 3. 처리가 완료되면, 다시 교과목 목록 페이지로 이동시킵니다.
    response.sendRedirect("sub1.jsp"); // 목록 페이지 파일명으로 변경하세요.
%>