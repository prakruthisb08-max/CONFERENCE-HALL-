<!--#include file="includes/config.asp" -->
<% RequireAdmin
Dim cn, rs
Set cn=OpenDb()
%>
<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Admin</title><link rel="stylesheet" href="assets/style.css"></head><body>
<div class="topbar"><div class="brand">▦ Conference Hall Booking · Admin</div><div class="nav"><a href="index.asp">Dashboard</a><a href="halls.asp">All Halls</a><a href="mybookings.asp">My Bookings</a><a href="logout.asp">Logout</a></div></div>
<div class="container"><div class="heading"><div><h1>Administration</h1><div class="muted">Manage halls and process reservation requests.</div></div></div>
<div class="grid" style="margin-bottom:22px"><div class="form-card"><h2>Add Conference Hall</h2><form method="post" action="hall_save.asp"><label>Hall Name *</label><input name="hallName" required><label>Building</label><input name="building"><label>Floor</label><input name="floorName"><label>Capacity *</label><input type="number" name="capacity" min="1" required><label>Seating Arrangement</label><input name="seating"><label>Description</label><textarea name="description"></textarea><label><input type="checkbox" name="projector" value="1" style="width:auto"> Projector</label><label><input type="checkbox" name="wifi" value="1" style="width:auto"> Wi-Fi</label><label><input type="checkbox" name="av" value="1" style="width:auto"> Audio / Video</label><div class="actions"><button class="btn" type="submit">Add Hall</button></div></form></div>
<div class="form-card"><h2>Conference Hall Register</h2><p class="muted">All active halls are shown here. Change a hall to maintenance when it cannot be booked.</p>
<% Set rs=cn.Execute("SELECT * FROM ConferenceHalls WHERE IsActive=1 ORDER BY HallName") %>
<div class="table-wrap"><table><tr><th>Hall</th><th>Capacity</th><th>Status</th><th>Action</th></tr><% Do Until rs.EOF %><tr><td><%=H(rs("HallName"))%></td><td><%=rs("Capacity")%></td><td><%=H(rs("HallStatus"))%></td><td><form method="post" action="hall_status.asp"><input type="hidden" name="hallID" value="<%=rs("HallID")%>"><input type="hidden" name="status" value="<% If rs("HallStatus")="Available" Then Response.Write "Under Maintenance" Else Response.Write "Available" End If %>"><button class="btn secondary" type="submit">Toggle</button></form></td></tr><% rs.MoveNext: Loop %></table></div>
</div></div>
<h2>Booking Requests</h2>
<% rs.Close: Set rs=cn.Execute("SELECT b.*,h.HallName,u.FullName,u.Department FROM Bookings b JOIN ConferenceHalls h ON h.HallID=b.HallID JOIN Users u ON u.UserID=b.UserID ORDER BY CASE b.Status WHEN 'Pending' THEN 0 ELSE 1 END,b.CreatedAt DESC") %>
<div class="table-wrap"><table><tr><th>ID</th><th>Employee</th><th>Department</th><th>Hall</th><th>Meeting</th><th>Date / Time</th><th>Participants</th><th>Status</th><th>Decision</th></tr>
<% Do Until rs.EOF %><tr><td><%=rs("BookingID")%></td><td><%=H(rs("FullName"))%></td><td><%=H(rs("Department"))%></td><td><%=H(rs("HallName"))%></td><td><%=H(rs("MeetingTitle"))%></td><td><%=H(rs("BookingDate"))%><br><%=H(rs("StartTime"))%>-<%=H(rs("EndTime"))%></td><td><%=rs("Participants")%></td><td><span class="pill <%=LCase(H(rs("Status")))%>"><%=H(rs("Status"))%></span></td><td><% If rs("Status")="Pending" Then %><form method="post" action="booking_action.asp"><input type="hidden" name="bookingID" value="<%=rs("BookingID")%>"><input name="remarks" placeholder="Remarks (optional)"><div class="actions"><button class="btn" name="decision" value="Approved">Approve</button><button class="btn danger" name="decision" value="Rejected">Reject</button></div></form><% Else %><%=H(rs("AdminRemarks"))%><% End If %></td></tr><% rs.MoveNext: Loop %>
</table></div></div></body></html>
<% rs.Close: cn.Close %>
