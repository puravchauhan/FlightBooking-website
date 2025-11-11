import flightbook.Flight;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*; // ✅ Correct package for JDBC classes
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FlightSearchservlet extends HttpServlet {

    @Override
   protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        String source = req.getParameter("source");
        String destination = req.getParameter("destination");
        String date = req.getParameter("date");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBconnect.getConnect();
            String query = "SELECT flight_name, source, destination, date, price, start_time, reach_time, duration, flight_image FROM flights WHERE source=? AND destination=? AND date=?";

            ps = con.prepareStatement(query);
            ps.setString(1, source);
            ps.setString(2, destination);
            ps.setString(3, date);

            rs = ps.executeQuery();

            List<Flight> flightList = new ArrayList<>();
            while (rs.next()) {
                Flight f = new Flight();
               
                f.setFlightName(rs.getString("flight_name"));
                f.setSource(rs.getString("source"));
                f.setDestination(rs.getString("destination"));
                f.setDate(rs.getString("date"));
                f.setPrice(rs.getDouble("price"));
                f.setStartTime(rs.getString("start_time"));
                f.setReachTime(rs.getString("reach_time"));
                f.setDuration(rs.getString("duration"));
                f.setFlightImage(rs.getString("flight_image"));
                flightList.add(f);
            }

            req.setAttribute("flights", flightList);
            RequestDispatcher rd = req.getRequestDispatcher("search.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            out.println("<h3 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) { e.printStackTrace(); }
        }
    }
}