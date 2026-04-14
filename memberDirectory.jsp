<%-- 
    Document   : memberDirectory
    Created on : 14 Apr 2026, 2:10:43 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@include file="header.jsp" %>

<div style="padding: 30px;">
    <h2 style="text-align: center; color: #2c3e50;">Club Member Directory</h2>
    
    <table border="1" style="width: 80%; margin: auto; border-collapse: collapse; background: white; box-shadow: 0 4px 8px rgba(0,0,0,0.05);">
        <tr style="background-color: #2c3e50; color: white;">
            <th style="padding: 12px;">No</th>
            <th style="padding: 12px;">Full Name</th>
            <th style="padding: 12px;">Matric Number</th>
            <th style="padding: 12px;">Club</th>
        </tr>
        
        <%
            // Ambil balik list dari session
            ArrayList<String[]> memberList = (ArrayList<String[]>) session.getAttribute("registeredMembers");

            if (memberList == null || memberList.isEmpty()) {
        %>
            <tr>
                <td colspan="4" style="padding: 20px; text-align: center; color: #2ecc71;">No members registered yet.</td>
            </tr>
        <%
            } else {
                for (int i = 0; i < memberList.size(); i++) {
                    String[] member = memberList.get(i);
        %>
            <tr style="background-color: <%= (i % 2 == 0) ? "grey" : "white" %>;">
                <td style="padding: 10px; text-align: center;"><%= i + 1 %></td>
                <td style="padding: 10px;"><%= member[0] %></td>
                <td style="padding: 10px; text-align: center;"><%= member[1] %></td>
                <td style="padding: 10px; text-align: center;"><%= member[2] %></td>
            </tr>
        <%
                }
            }
        %>
    </table>
    
    <div style="text-align: center; margin-top: 20px;">
        <a href="registerClub.jsp" style="color: black; text-decoration: none;">+ Add More Students</a>
    </div>
</div>

<br><br><br>
<%@include file="footer.jsp" %>