<!--#include file="includes/config.asp" -->
<% RequireLogin
Dim cn, rs, hallID, msg, selectedHall
hallID=0: If IsNumeric(Request.QueryString("hall")) Then hallID=CLng(Request.QueryString("hall"))
msg=""
Set cn=OpenDb()
Set rs=cn.Execute("SELECT HallID,HallName,Capacity,HallStatus FROM ConferenceHalls WHERE HallID=" & hallID & " AND IsActive=1")
If rs.EOF Then
 rs.Close: cn.Close: Response.Write "Conference hall not found. <a href='halls.asp'>Back</a>": Response.End
End If
selectedHall=rs("HallName")
rs.Close
If Request.ServerVariables("REQUEST_METHOD")="POST" Then
 Dim cmd, meeting, purpose, bookDate, startTime, endTime, participants, facilities, overlap
 meeting=Trim(Request.Form("meeting")): purpose=Trim(Request.Form("purpose"))
 bookDate=Trim(Request.Form("bookingDate")): startTime=Trim(Request.Form("startTime")): endTime=Trim(Request.Form("endTime"))
 participants=0: If IsNumeric(Request.Form("participants")) Then participants=CLng(Request.Form("participants"))
 facilities=Trim(Request.Form("facilities"))
 If meeting="" Or bookDate="" Or startTime="" Or endTime="" Or participants<1 Then
   msg="Please complete all required fields."
 ElseIf endTime<=startTime Then
   msg="End time must be later than start time."
 Else
   Set rs=cn.Execute("SELECT Capacity,HallStatus FROM ConferenceHalls WHERE HallID=" & hallID)
   If participants>CLng(rs("Capacity")) Then
     msg="Participant count exceeds this hall's capacity."
   ElseIf rs("HallStatus")<>"Available" Then
     msg="This hall is under maintenance and cannot be booked."
   Else
     rs.Close
     Set cmd=Server.CreateObject("ADODB.Command"): Set cmd.ActiveConnection=cn: cmd.CommandType=1
     cmd.CommandText="SELECT COUNT(*) AS Cnt FROM Bookings WHERE HallID=? AND BookingDate=? AND Status='Approved' AND StartTime < ? AND EndTime > ?"
     cmd.Parameters.Append cmd.CreateParameter("@h",3,1,,hallID)
     cmd.Parameters.Append cmd.CreateParameter("@d",7,1,,bookDate)
     cmd.Parameters.Append cmd.CreateParameter("@e",200,1,8,endTime)
     cmd.Parameters.Append cmd.CreateParameter("@s",200,1,8,startTime)
     Set rs=cmd.Execute
     If CLng(rs("Cnt"))>0 Then
       msg="This hall is already approved for an overlapping time. Please choose another slot."
     Else
       rs.Close
       Set cmd=Server.CreateObject("ADODB.Command"): Set cmd.ActiveConnection=cn: cmd.CommandType=1
       cmd.CommandText="INSERT INTO Bookings(UserID,HallID,MeetingTitle,MeetingPurpose,BookingDate,StartTime,EndTime,Participants,RequiredFacilities,Status) VALUES(?,?,?,?,?,?,?,?,?,'Pending')"
       cmd.Parameters.Append cmd.CreateParameter("@u",3,1,,CLng(Session("UserID")))
       cmd.Parameters.Append cmd.CreateParameter("@h",3,1,,hallID)
       cmd.Parameters.Append cmd.CreateParameter("@t",200,1,150,meeting)
       cmd.Parameters.Append cmd.CreateParameter("@p",201,1,4000,purpose)
       cmd.Parameters.Append cmd.CreateParameter("@d",7,1,,bookDate)
       cmd.Parameters.Append cmd.CreateParameter("@st",200,1,8,startTime)
       cmd.Parameters.Append cmd.CreateParameter("@et",200,1,8,endTime)
       cmd.Parameters.Append cmd.CreateParameter("@n",3,1,,participants)
       cmd.Parameters.Append cmd.CreateParameter("@f",200,1,500,facilities)
       cmd.Execute
       cn.Execute "INSERT INTO Notifications(UserID,Message) SELECT UserID,'New conference hall booking request requires review.' FROM Users WHERE Role='Admin'"
       cn.Close: Response.Redirect "mybookings.asp?sent=1"
     End If
   End If
   If Not rs Is Nothing Then If rs.State=1 Then rs.Close
 End If
 End If
End If
%>
<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Book Hall</title><link rel="stylesheet" href="assets/style.css"></head><body>
<div class="topbar"><div class="brand">▦ Conference Hall Booking</div><div class="nav"><a href="index.asp">Dashboard</a><a href="halls.asp">All Halls</a><a href="mybookings.asp">My Bookings</a><a href="logout.asp">Logout</a></div></div>
<div class="container"><div class="heading"><div><h1>Book <%=H(selectedHall)%></h1><div class="muted">Submit a reservation request for admin approval.</div></div></div><div class="form-card">
<% If msg<>"" Then %><div class="alert error"><%=H(msg)%></div><% End If %>
<form method="post" action="book.asp?hall=<%=hallID%>"><div class="form-grid">
<div class="full"><label>Meeting Title *</label><input name="meeting" required maxlength="150"></div>
<div class="full"><label>Meeting Purpose</label><textarea name="purpose"></textarea></div>
<div><label>Booking Date *</label><input type="date" name="bookingDate" required min="<%=Year(Date())%>-<%=Right("0"&Month(Date()),2)%>-<%=Right("0"&Day(Date()),2)%>"></div>
<div><label>Number of Participants *</label><input type="number" name="participants" min="1" required></div>
<div><label>Start Time *</label><input type="time" name="startTime" required></div>
<div><label>End Time *</label><input type="time" name="endTime" required></div>
<div class="full"><label>Required Facilities</label><input name="facilities" placeholder="Projector, Wi-Fi, video conference..."></div>
</div><div class="actions"><button class="btn" type="submit">Submit Booking Request</button><a class="btn secondary" href="halls.asp">Cancel</a></div></form></div></div></body></html>
<% cn.Close %>
