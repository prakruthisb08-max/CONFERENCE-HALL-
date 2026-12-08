<!--#include file="includes/config.asp" -->
<%
Dim msg, cn, cmd, rs, username, password
msg = ""
If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
    username = Trim(Request.Form("username"))
    password = Request.Form("password")
    Set cn = OpenDb()
    Set cmd = Server.CreateObject("ADODB.Command")
    Set cmd.ActiveConnection = cn
    cmd.CommandType = 1
    cmd.CommandText = "SELECT UserID, FullName, Role FROM Users WHERE Username=? AND PasswordHash=SHA2(?,256) AND IsActive=1"
    cmd.Parameters.Append cmd.CreateParameter("@u", 200, 1, 50, username)
    cmd.Parameters.Append cmd.CreateParameter("@p", 200, 1, 255, password)
    Set rs = cmd.Execute
    If Not rs.EOF Then
        Session("UserID") = rs("UserID")
        Session("FullName") = rs("FullName")
        Session("Role") = rs("Role")
        rs.Close: cn.Close
        Response.Redirect "index.asp"
    Else
        msg = "Invalid username or password."
    End If
    rs.Close: cn.Close
End If
%>
<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Sign in | Conference Hall Booking</title><link rel="stylesheet" href="assets/style.css"></head>
<body><div class="login-wrap"><div class="login-card"><div class="login-mark">▦</div><h1>Conference Hall Booking</h1><p class="muted">Sign in to manage and reserve meeting spaces.</p>
<% If msg<>"" Then %><div class="alert error"><%=H(msg)%></div><% End If %>
<form method="post" action="login.asp"><label>Username</label><input name="username" required autocomplete="username"><label>Password</label><input type="password" name="password" required autocomplete="current-password"><div class="actions"><button class="btn" type="submit" style="width:100%">Login</button></div></form>
<p class="muted" style="font-size:12px;margin-top:20px">Demo admin: admin / Admin@123<br>Demo employee: employee1 / Employee@123</p></div></div></body></html>
