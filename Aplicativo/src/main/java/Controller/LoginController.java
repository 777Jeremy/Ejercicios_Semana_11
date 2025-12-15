package Controller;

import DAO.UsuarioDAO;
import DAO.UsuarioDAOImpl;
import Modelo.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    private UsuarioDAO usuarioDAO = new UsuarioDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rol = request.getParameter("rol");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Usuario usuario = usuarioDAO.validarLogin(email, password, rol);

        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);

            if (rol.equals("admin")) {
                response.sendRedirect("admin.jsp");
            } else if (rol.equals("docente")) {
                response.sendRedirect("docente.jsp");
            } else if (rol.equals("alumno")) {
                response.sendRedirect("estudiante.jsp");
            }

        } else {
            request.setAttribute("error", "Credenciales incorrectas");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}
