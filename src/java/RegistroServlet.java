import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/*
 * Servlet encargado de recibir la información enviada
 * desde el formulario de registro de usuarios.
 */
@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    /*
     * Método que procesa la información enviada mediante POST.
     */
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener los datos enviados desde el formulario
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");

        // Enviar los datos a la página JSP
        request.setAttribute("nombre", nombre);
        request.setAttribute("correo", correo);

        // Redireccionar a la página de resultados
        request.getRequestDispatcher("resultado.jsp")
                .forward(request, response);
    }

    /*
     * Si el usuario intenta ingresar directamente al Servlet,
     * será redireccionado al formulario principal.
     */
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("index.html");
    }
}