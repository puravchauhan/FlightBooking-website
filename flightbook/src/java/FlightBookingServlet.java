import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class FlightBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        String flightName = req.getParameter("flightName");
        String source = req.getParameter("source");
        String destination = req.getParameter("destination");
        String date = req.getParameter("date");
        String price = req.getParameter("price");
        String passengerName = req.getParameter("passengerName");
        String email = req.getParameter("email");
        String mobile = req.getParameter("mobile");
        String seatNumber = req.getParameter("seatNumber");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBconnect.getConnect();

            // ✅ Check if seat is already booked
            String checkQuery = "SELECT * FROM bookings WHERE flight_name=? AND date=? AND seat_number=?";
            ps = con.prepareStatement(checkQuery);
            ps.setString(1, flightName);
            ps.setString(2, date);
            ps.setString(3, seatNumber);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                out.println("<h3 style='color:red;text-align:center;'>Seat already booked! Please select another seat.</h3>");
                return;
            }
            rs.close();
            ps.close();

            // ✅ Insert booking
            String insertQuery = "INSERT INTO bookings (flight_name, source, destination, date, price, passenger_name, email, mobile, seat_number) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(insertQuery);
            ps.setString(1, flightName);
            ps.setString(2, source);
            ps.setString(3, destination);
            ps.setString(4, date);
            ps.setString(5, price);
            ps.setString(6, passengerName);
            ps.setString(7, email);
            ps.setString(8, mobile);
            ps.setString(9, seatNumber);

            int rows = ps.executeUpdate();

            if (rows > 0) {
               out.println("<!DOCTYPE html>");
                out.println("<html lang='en'><head>");
                out.println("<meta charset='UTF-8'><meta name='viewport' content='width=device-width, initial-scale=1'>");
                out.println("<title>Booking Confirmation</title>");
                out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css' rel='stylesheet'>");

                out.println("<style>");
                out.println("body{background:#f4f7fa;font-family:Poppins,sans-serif;}");
                out.println(".modal-content{border-radius:20px;animation:zoomIn 0.6s ease;}");
                out.println("@keyframes zoomIn{0%{transform:scale(0.5);opacity:0;}100%{transform:scale(1);opacity:1;}}");
                out.println(".success-icon{font-size:60px;color:#28a745;animation:pop 0.8s ease;}");
                out.println("@keyframes pop{0%{transform:scale(0);opacity:0;}80%{transform:scale(1.2);opacity:1;}100%{transform:scale(1);}}");
                out.println("</style></head><body>");

                out.println("<div class='modal fade show' id='bookingModal' tabindex='-1' style='display:block;background:rgba(0,0,0,0.6);'>");
                out.println("<div class='modal-dialog modal-dialog-centered'><div class='modal-content text-center p-4 shadow-lg'>");
                out.println("<div class='modal-body'>");
                out.println("<div class='success-icon mb-3'>✅</div>");
                out.println("<h3 class='text-success mb-3'>Booking Confirmed!</h3>");
                out.println("<p class='text-muted mb-2'>Your flight has been booked successfully.</p>");
                out.println("<p><b>Flight:</b> " + flightName + " | <b>Seat:</b> " + seatNumber + "</p>");
                out.println("<p><b>Date:</b> " + date + " | <b>Price:</b> ₹" + price + "</p>");
                out.println("<div class='d-flex justify-content-center gap-3 mt-3'>");
                out.println("<a href='fligtBooking.jsp' class='btn btn-primary'>Back </a>");
  
                out.println("</div></div></div></div></div>");

                out.println("<script src='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js'></script>");
                out.println("<script>setTimeout(()=>{window.location.href='MyBookings.jsp';},4000);</script>");
                out.println("</body></html>");

            } else {
                out.println("<h3 style='color:red;text-align:center;'>Booking failed. Please try again.</h3>");
            }


        } catch (Exception e) {
            out.println("<h3 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception ex) {}
        }
    }
}
