<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Student Club Registration System</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background-color: #f4f4f4; }
            
            .main-header { 
                background: #004a99; 
                color: white; 
                padding: 30px; 
                text-align: center; 
                margin-bottom: 0;
                border-radius: 8px 8px 0 0;
            }
            .main-header h1 { margin: 0; font-size: 28px; text-transform: uppercase; letter-spacing: 2px; }
            .main-header p { margin: 5px 0 0; opacity: 0.8; }

            nav { background: #333; padding: 12px; margin-bottom: 20px; border-radius: 0 0 8px 8px; }
            nav a { color: white; margin-right: 20px; text-decoration: none; font-weight: bold; }
            nav a:hover { color: #ffcc00; } /* Efek bila mouse lalu */

            .content { 
                padding: 30px; 
                border: 1px solid #ddd; 
                min-height: 350px; 
                background: white; 
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            }
            
            table { border-collapse: collapse; width: 100%; margin-top: 20px; }
            th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
            th { background-color: #f2f2f2; }
        </style>
    </head>
    <body>

        <header class="main-header">
            <h1>Student Club Registration System</h1>
            <p>Fakulti Sains Komputer dan Matematik (FSKM)</p>
        </header>

        <nav>
            <a href="registerClub.jsp">Registration Page</a>
            <a href="feeCalculator.jsp">Fee Calculator Page</a>
            <a href="memberDirectory.jsp">Club Member Directory</a>
        </nav>

        <div class="content">