<%-- 
    Document   : processRegistration
    Created on : Apr 14, 2026, 3:45:45 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<h2>Registration Confirmation</h2>
<%@page import="java.util.ArrayList"%>

<%
    // 1. Ambil data dari form
    String name = request.getParameter("studentName");
    String matric = request.getParameter("matricNo");
    String club = request.getParameter("club");

    ArrayList<String[]> memberList = (ArrayList<String[]>) session.getAttribute("registeredMembers");
    if (memberList == null) {
        memberList = new ArrayList<String[]>();
    }

    // 3. Masukkan data baru ke dalam list (simpan dalam array String)
    if (name != null && matric != null) {
        memberList.add(new String[]{name, matric, club});
    }

    // 4. Simpan balik ArrayList yang dah dikemaskini ke dalam session
    session.setAttribute("registeredMembers", memberList);
%>

<div style="padding: 30px; text-align: center; background: white; margin: 20px auto; max-width: 500px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
    <h2 style="color: #2ecc71;">Registration Successful!</h2>
    <p>Data has been added to the directory.</p>
    <hr>
    <div style="text-align: left; padding: 10px;">
        <b>Name:</b> <%= name %><br>
        <b>Matric:</b> <%= matric %><br>
        <b>Club:</b> <%= club %>
    </div>
    <br>
    <a href="memberDirectory.jsp" style="background: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px;">View Directory</a>
</div>

<%@include file="footer.jsp" %>
