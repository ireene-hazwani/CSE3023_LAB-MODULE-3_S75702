<%-- 
    Document   : feeCalculator
    Created on : Apr 14, 2026, 3:46:26 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<h2>Membership Fee Calculator</h2>
<form method="GET">
    <label>Number of Activities Joined (RM10 per activity):</label><br>
    <input type="number" name="numActivities" min="0" required>
    <input type="submit" value="Calculate Fee">
</form>

<%
    String activityInput = request.getParameter("numActivities");
    if (activityInput != null) {
        int activities = Integer.parseInt(activityInput);
        double totalFee = activities * 10.0;
%>
    <h3>Calculation Result:</h3>
    <p>Total Fee: <strong>RM <%= String.format("%.2f", totalFee) %></strong></p>
<%
    }
%>
<%@include file="footer.jsp" %>
