package Controller;

import Modelo.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/estudiante")
public class EstudianteController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario != null && usuario.getRol().equals("alumno")) {
            request.getRequestDispatcher("estudiante.jsp").forward(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }
}
