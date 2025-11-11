import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            // ✅ Validate using validationservlet
            boolean valid = validationservlet.checkUser(email, password);

            if (valid) {
                // ✅ Forward to index.html if valid
               res.sendRedirect("index.html");

            } else {
                // ❌ Invalid → show message and include login page
                out.println("<!DOCTYPE html>");
                out.println("<html lang='en'>");
                out.println("<head>");
                out.println("<meta charset='UTF-8' />");
                out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
                out.println("<title>Error Modal</title>");
                out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css' rel='stylesheet' />");
                out.println("<style>");
                out.println(".error-modal { border: 1px solid #dc3545; box-shadow: 0 0 15px rgba(220, 53, 69, 0.4); animation: fadeIn 0.3s ease-in-out; }");
                out.println("@keyframes fadeIn { from { opacity: 0; transform: scale(0.95);} to { opacity: 1; transform: scale(1);} }");
                out.println(".modal-body svg { margin-bottom: 15px; }");
                out.println(".modal-body p { font-size: 1.1rem; color: #333; }");
                out.println(".btn-outline-danger { border-color: #dc3545; color: #dc3545; }");
                out.println(".btn-outline-danger:hover { background-color: #dc3545; color: #fff; }");
                out.println("</style>");
                out.println("</head>");
                out.println("<body class='bg-light d-flex justify-content-center align-items-center vh-100'>");

                // Modal HTML
                out.println("<div class='modal fade show' id='errorModal' tabindex='-1' aria-labelledby='errorModalLabel' aria-modal='true' role='dialog' style='display:block; background:rgba(0,0,0,0.5);'>");
                out.println("  <div class='modal-dialog modal-dialog-centered'>");
                out.println("    <div class='modal-content error-modal'>");
                out.println("      <div class='modal-header'>");
                out.println("        <h5 class='modal-title' id='errorModalLabel'>Oops! Something Went Wrong</h5>");
                out.println("        <button type='button' class='btn-close' onclick='redirectToLogin()'></button>");
                out.println("      </div>");
                out.println("      <div class='modal-body text-center'>");
                out.println("        <svg xmlns='http://www.w3.org/2000/svg' width='64' height='64' fill='#dc3545' class='bi bi-x-circle' viewBox='0 0 16 16'>");
                out.println("          <path d='M8 15A7 7 0 1 0 8 1a7 7 0 0 0 0 14zm3.354-9.646a.5.5 0 0 1 0 .707L8.707 8l2.647 2.646a.5.5 0 0 1-.707.707L8 8.707l-2.646 2.647a.5.5 0 0 1-.707-.707L7.293 8 4.646 5.354a.5.5 0 1 1 .707-.707L8 7.293l2.646-2.647a.5.5 0 0 1 .707 0z'/>");
                out.println("        </svg>");
                out.println("        <p>Invalid Email or Password. Please try again!</p>");
                out.println("      </div>");
                out.println("      <div class='modal-footer'>");
                out.println("        <button type='button' class='btn btn-outline-dark' onclick='redirectToLogin()'>Close</button>");
                out.println("      </div>");
                out.println("    </div>");
                out.println("  </div>");
                out.println("</div>");

                // Bootstrap JS + Redirect Script
                out.println("<script src='https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js'></script>");
                out.println("<script>");
                out.println("function redirectToLogin(){ window.location.href='login.html'; }");
                out.println("setTimeout(redirectToLogin, 8000);"); // Auto close after 3 sec
                out.println("</script>");
                out.println("</body>");
                out.println("</html>");
            }
        } catch (Exception e) {
             out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        doPost(req, res);
    }
}