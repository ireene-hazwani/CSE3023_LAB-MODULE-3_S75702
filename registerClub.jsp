<%-- 
    Document   : registerClub
    Created on : Apr 14, 2026, 3:44:10 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<h2>Student Club Registration</h2>
<form action="processRegistration.jsp" method="POST">
    <label>Student Name:</label><br>
    <input type="text" name="studentName" required><br><br>
    
    <label>Matric Number:</label><br>
    <input type="text" name="matricNo" required><br><br>
    
    <label>Selected Club:</label><br>
    <select name="club">
        <option value="Computer Science Club">Computer Science Club</option>
        <option value="Math Society">Math Society</option>
        <option value="Robotics Club">Robotics Club</option>
    </select><br><br>
    
    <input type="submit" value="Register">
</form>
<%@include file="footer.jsp" %>
