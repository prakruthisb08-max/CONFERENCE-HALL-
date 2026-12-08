<!--#include file="includes/config.asp" -->
<% RequireLogin
Dim cn, rs, sql, d
Set cn=OpenDb()
sql="SELECT h.*, (SELECT COUNT(*) FROM Bookings b WHERE b.HallID=h.HallID AND b.BookingDate=CURDATE() AND b.Status='Approved' AND CURTIME() BETWEEN b.StartTime AND b.EndTime) AS BusyNow FROM ConferenceHalls h WHERE h.IsActive=1 ORDER BY h.HallName"
Set rs=cn.Execute(sql)
%>
<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>All Conference Halls</title><link rel="stylesheet" href="assets/style.css"></head><body>
<div class="topbar"><div class="brand">▦ Conference Hall Booking</div><div class="nav"><a href="index.asp">Dashboard</a><a href="halls.asp">All Halls</a><a href="mybookings.asp">My Bookings</a><% If LCase(Session("Role"))="admin" Then %><a href="admin.asp">Admin</a><% End If %><a href="logout.asp">Logout</a></div></div>
<div class="container"><div class="heading"><div><h1>All Conference Halls</h1><div class="muted">Browse every registered conference hall in the organization.</div></div></div>
<div class="grid">
<% Do Until rs.EOF %>
<div class="card"><div class="hall-top"><div class="hall-icon">▦</div><span class="pill <% If rs("HallStatus")="Available" And rs("BusyNow")=0 Then Response.Write "available" Else Response.Write "maintenance" End If %>"><% If rs("HallStatus")="Under Maintenance" Then Response.Write "Under Maintenance" ElseIf rs("BusyNow")>0 Then Response.Write "Booked Now" Else Response.Write "Available Now" End If %></span></div>
<h2 style="margin-top:15px"><%=H(rs("HallName"))%></h2><p class="muted"><%=H(rs("Building"))%> · <%=H(rs("FloorName"))%></p>
<div class="details"><div>👥 Capacity: <b><%=H(rs("Capacity"))%></b></div><div>🪑 <%=H(rs("SeatingArrangement"))%></div><div>📽 Projector: <b><% If rs("Projector") Then Response.Write "Yes" Else Response.Write "No" End If %></b></div><div>📶 Wi-Fi: <b><% If rs("Wifi") Then Response.Write "Yes" Else Response.Write "No" End If %></b></div><div>🔊 Audio/Video: <b><% If rs("AudioVideo") Then Response.Write "Yes" Else Response.Write "No" End If %></b></div></div>
<p class="muted"><%=H(rs("Description"))%></p><div class="actions"><a class="btn" href="book.asp?hall=<%=rs("HallID")%>">Book This Hall</a></div></div>
<% rs.MoveNext: Loop %>
</div></div><div class="footer">Availability shown as current status. Select a date and time to check the schedule.</div></body></html>
<% rs.Close: cn.Close %>
