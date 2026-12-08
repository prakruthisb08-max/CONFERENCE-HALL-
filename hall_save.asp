<!--#include file="includes/config.asp" -->
<% RequireAdmin
Dim cn, cmd, cap, p, w, av
cap=0: If IsNumeric(Request.Form("capacity")) Then cap=CLng(Request.Form("capacity"))
p=0:w=0:av=0
If Request.Form("projector")="1" Then p=1
If Request.Form("wifi")="1" Then w=1
If Request.Form("av")="1" Then av=1
If Trim(Request.Form("hallName"))="" Or cap<1 Then Response.Redirect "admin.asp"
Set cn=OpenDb(): Set cmd=Server.CreateObject("ADODB.Command"): Set cmd.ActiveConnection=cn: cmd.CommandType=1
cmd.CommandText="INSERT INTO ConferenceHalls(HallName,Building,FloorName,Capacity,SeatingArrangement,Description,Projector,Wifi,AudioVideo) VALUES(?,?,?,?,?,?,?,?,?)"
cmd.Parameters.Append cmd.CreateParameter("@n",200,1,100,Trim(Request.Form("hallName")))
cmd.Parameters.Append cmd.CreateParameter("@b",200,1,100,Trim(Request.Form("building")))
cmd.Parameters.Append cmd.CreateParameter("@f",200,1,50,Trim(Request.Form("floorName")))
cmd.Parameters.Append cmd.CreateParameter("@c",3,1,,cap)
cmd.Parameters.Append cmd.CreateParameter("@s",200,1,100,Trim(Request.Form("seating")))
cmd.Parameters.Append cmd.CreateParameter("@d",201,1,4000,Trim(Request.Form("description")))
cmd.Parameters.Append cmd.CreateParameter("@p",11,1,,p)
cmd.Parameters.Append cmd.CreateParameter("@w",11,1,,w)
cmd.Parameters.Append cmd.CreateParameter("@a",11,1,,av)
cmd.Execute: cn.Close: Response.Redirect "admin.asp"
%>
