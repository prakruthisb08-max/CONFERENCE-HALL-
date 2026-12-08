CONFERENCE HALL BOOKING SYSTEM
Classic ASP (VBScript) + HTML/CSS + MySQL via MySQL ODBC 5.1

CONTENTS
- ASP pages: login.asp, index.asp, halls.asp, book.asp, mybookings.asp, admin.asp, booking_action.asp, logout.asp
- includes/config.asp: database connection and shared helpers
- assets/style.css: responsive UI
- database/ConferenceBookingDB.sql: database and sample data

REQUIREMENTS
1. Windows IIS with ASP enabled.
2. MySQL Server.
3. SQLyog Community.
4. MySQL ODBC 5.1 Driver (32-bit or 64-bit matching the IIS application pool).
5. IIS application pool configured to the matching bitness.

INSTALLATION
1. Open SQLyog and connect to your MySQL server.
2. Run database/ConferenceBookingDB.sql.
3. Copy this folder to (for example) C:\inetpub\wwwroot\ConferenceHallBooking.
4. Open includes/config.asp and update DB_SERVER, DB_NAME, DB_USER and DB_PASSWORD.
5. In IIS Manager:
   - Enable ASP under Windows Features / IIS Application Development Features.
   - Add a website or application pointing to this folder.
   - Set Default Document to login.asp.
   - Ensure the application pool has Classic ASP enabled.
6. Browse to http://localhost/ConferenceHallBooking/login.asp

SAMPLE ACCOUNTS
Admin: admin / Admin@123
Employee: employee1 / Employee@123

The SQL script stores SHA-256 password hashes using MySQL SHA2().
Do not use sample passwords in production. Change them immediately.

BOOKING RULES
- Employees can see all registered halls and their capacity/facilities.
- Booking requests are submitted as Pending.
- Admin can approve or reject requests.
- Approved bookings cannot overlap for the same hall and date.
- A pending request does not block a time slot until approved.
- Admin can add halls from the Admin page.

IMPORTANT
This is a starter application. Before production use, add HTTPS, CSRF protection,
rate limiting, stronger audit logging, secure cookie settings, and your organization's
approved password-reset process. Classic ASP is legacy technology; keep IIS and Windows
patched. The connection string uses the MySQL ODBC 5.1 Driver name; if your installed
driver has a different exact name, update it in includes/config.asp.
