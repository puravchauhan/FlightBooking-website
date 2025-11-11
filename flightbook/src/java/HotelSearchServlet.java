import flightbook.Hotel;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class HotelSearchServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

     
        String city = req.getParameter("city");
        String checkin = req.getParameter("checkin");
        String checkout = req.getParameter("checkout");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBconnect.getConnect();

          
            String query = "SELECT hotel_id, hotel_name, city, ratings, rules, check_in, check_out, " +
                           "about_property, price, taxes_fees, reviews, image1, image2, image3, " +
                           "type, bed, facilities " +
                           "FROM hotel_details WHERE city=? AND check_in=? AND check_out=?";

            ps = con.prepareStatement(query);
            ps.setString(1, city);
            ps.setString(2, checkin);
            ps.setString(3, checkout);

            rs = ps.executeQuery();

            List<Hotel> hotelList = new ArrayList<>();

            while (rs.next()) {
                Hotel h = new Hotel();

                h.setHotelId(rs.getInt("hotel_id"));
                h.setHotelName(rs.getString("hotel_name"));
                h.setCity(rs.getString("city"));
                h.setRatings(rs.getDouble("ratings"));
                h.setRules(rs.getString("rules"));
                h.setCheckIn(rs.getString("check_in"));
                h.setCheckOut(rs.getString("check_out"));
                h.setAboutProperty(rs.getString("about_property"));
                h.setPrice(rs.getDouble("price"));
                h.setTaxesFees(rs.getDouble("taxes_fees"));
                h.setReviews(rs.getString("reviews"));
                h.setImage1(rs.getString("image1"));
                h.setImage2(rs.getString("image2"));
                h.setImage3(rs.getString("image3"));
                h.setType(rs.getString("type"));
                h.setBed(rs.getString("bed"));
                h.setFacilities(rs.getString("facilities"));

                hotelList.add(h);
            }

            req.setAttribute("hotels", hotelList);
            RequestDispatcher rd = req.getRequestDispatcher("hotel_search.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            out.println("<h3 style='color:red;text-align:center;'>Error: " + e.getMessage() + "</h3>");
            e.printStackTrace(out);
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) { e.printStackTrace(); }
        }
    }
}
