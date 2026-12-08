<!--#include file="includes/config.asp" -->
<% RequireAdmin
Dim cn, cmd, bookingID, decision, remarks, rs, sql
bookingID=0: If IsNumeric(Request.Form("bookingID")) Then bookingID=CLng(Request.Form("bookingID"))
decision=Request.Form("decision"): remarks=Trim(Request.Form("remarks"))
If decision<>"Approved" And decision<>"Rejected" Then Response.Redirect "admin.asp"
Set cn=OpenDb()
If decision="Approved" Then
 Set rs=cn.Execute("SELECT HallID,BookingDate,StartTime,EndTime FROM Bookings WHERE BookingID=" & bookingID & " AND Status='Pending'")
 If Not rs.EOF Then
  sql="SELECT COUNT(*) AS Cnt FROM Bookings WHERE HallID=" & CLng(rs("HallID")) & " AND BookingDate='" & Replace(CStr(rs("BookingDate")),"'","''") & "' AND Status='Approved' AND StartTime < '" & Replace(CStr(rs("EndTime")),"'","''") & "' AND EndTime > '" & Replace(CStr(rs("StartTime")),"'","''") & "'"
  Dim chk: Set chk=cn.Execute(sql)
  If CLng(chk("Cnt"))>0 Then
    chk.Close: rs.Close: cn.Close: Response.Write "Cannot approve: another approved booking overlaps this time. <a href='admin.asp'>Back</a>": Response.End
  End If
  chk.Close
 End If
 rs.Close
End If
Set cmd=Server.CreateObject("ADODB.Command"): Set cmd.ActiveConnection=cn: cmd.CommandType=1
cmd.CommandText="UPDATE Bookings SET Status=?,AdminRemarks=? WHERE BookingID=? AND Status='Pending'"
cmd.Parameters.Append cmd.CreateParameter("@s",200,1,20,decision)
cmd.Parameters.Append cmd.CreateParameter("@r",200,1,500,remarks)
cmd.Parameters.Append cmd.CreateParameter("@b",3,1,,bookingID)
cmd.Execute
cn.Execute "INSERT INTO Notifications(UserID,Message) SELECT UserID,'Your conference hall booking status was updated.' FROM Bookings WHERE BookingID=" & bookingID
cn.Close: Response.Redirect "admin.asp"
%>
