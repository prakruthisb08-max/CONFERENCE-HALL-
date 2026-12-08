<%
Option Explicit

Const DB_SERVER = "localhost"
Const DB_NAME = "ConferenceBookingDB"
Const DB_USER = "root"
Const DB_PASSWORD = "CHANGE_THIS_PASSWORD"

Function OpenDb()
    Dim cn, cs
    Set cn = Server.CreateObject("ADODB.Connection")
    cs = "Driver={MySQL ODBC 5.1 Driver};Server=" & DB_SERVER & _
         ";Database=" & DB_NAME & ";User=" & DB_USER & _
         ";Password=" & DB_PASSWORD & ";Option=3;"
    cn.Open cs
    Set OpenDb = cn
End Function

Function H(value)
    H = Server.HTMLEncode("" & value)
End Function

Function IsLoggedIn()
    IsLoggedIn = (Len("" & Session("UserID")) > 0)
End Function

Sub RequireLogin()
    If Not IsLoggedIn() Then
        Response.Redirect "login.asp"
    End If
End Sub

Sub RequireAdmin()
    RequireLogin
    If LCase("" & Session("Role")) <> "admin" Then
        Response.Status = "403 Forbidden"
        Response.Write "Access denied. Admin permission is required."
        Response.End
    End If
End Sub

Function SqlDate(value)
    SqlDate = Replace(Trim("" & value), "'", "''")
End Function
%>
