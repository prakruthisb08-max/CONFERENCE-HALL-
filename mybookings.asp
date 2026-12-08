<!--#include file="includes/config.asp" -->
<% RequireLogin
Dim cn, rs, sql
Set cn=OpenDb()
sql="SELECT b.*,h.HallName FROM Bookings b INNER JOIN ConferenceHalls h ON h.HallID=b.HallID WHERE b.UserID=" & CLng(Session("UserID")) & " ORDER BY b.CreatedAt DESC"
Set rs=cn.Execute(sql)
%>
<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>My Bookings</title><link rel="stylesheet" href="assets/style.css"></head><body>
<div class="topbar"><div class="brand">▦ Conference Hall Booking</div><div class="nav"><a href="index.asp">Dashboard</a><a href="halls.asp">All Halls</a><a href="mybookings.asp">My Bookings</a><% If LCase(Session("Role"))="admin" Then %><a href="admin.asp">Admin</a><% End If %><a href="logout.asp">Logout</a></div></div>
<div class="container"><div class="heading"><div><h1>My Bookings</h1><div class="muted">Your conference hall reservation history.</div></div><a class="btn" href="halls.asp">New Booking</a></div>
<% If Request.QueryString("sent")="1" Then %><div class="alert">Booking request submitted successfully. It is awaiting admin approval.</div><% End If %>
<div class="table-wrap"><table><tr><th>ID</th><th>Hall</th><th>Meeting</th><th>Date</th><th>Time</th><th>Participants</th><th>Status</th><th>Remarks</th></tr>
<% If rs.EOF Then %><tr><td colspan="8">You have not made any bookings yet.</td></tr><% End If %>
<% Do Until rs.EOF %><tr><td><%=rs("BookingID")%></td><td><%=H(rs("HallName"))%></td><td><%=H(rs("MeetingTitle"))%></td><td><%=H(rs("BookingDate"))%></td><td><%=H(rs("StartTime"))%> - <%=H(rs("EndTime"))%></td><td><%=rs("Participants")%></td><td><span class="pill <%=LCase(H(rs("Status")))%>"><%=H(rs("Status"))%></span></td><td><%=H(rs("AdminRemarks"))%></td></tr><% rs.MoveNext: Loop %>
</table></div></div></body></html>
<% rs.Close: cn.Close %>
