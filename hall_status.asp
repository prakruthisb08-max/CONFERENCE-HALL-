<!--#include file="includes/config.asp" -->
<% RequireAdmin
Dim cn, cmd, s, hID
s=Request.Form("status"): hID=0: If IsNumeric(Request.Form("hallID")) Then hID=CLng(Request.Form("hallID"))
If s<>"Available" And s<>"Under Maintenance" Then Response.Redirect "admin.asp"
Set cn=OpenDb(): Set cmd=Server.CreateObject("ADODB.Command"): Set cmd.ActiveConnection=cn: cmd.CommandType=1
cmd.CommandText="UPDATE ConferenceHalls SET HallStatus=? WHERE HallID=?"
cmd.Parameters.Append cmd.CreateParameter("@s",200,1,30,s)
cmd.Parameters.Append cmd.CreateParameter("@h",3,1,,hID)
cmd.Execute: cn.Close: Response.Redirect "admin.asp"
%>
