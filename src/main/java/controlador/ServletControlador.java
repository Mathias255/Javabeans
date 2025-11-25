package controlador;
/*
Autores: Dilan Salazar, Alexis González
Fecha: 25/11/2025
Descripción: Servlet controlador encargado de gestionar acciones relacionadas
con el manejo de variables en distintos alcances: request, session y application.
*/

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import modelo.Rectangulo;

@WebServlet(name = "ServletControlador", urlPatterns = {"/ServletControlador"})
public class ServletControlador extends HttpServlet {

    /**
     * Método principal que procesa todas las solicitudes GET y POST.
     * Dependiendo del parámetro "accion", se ejecutan distintas operaciones.
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Recupera la acción enviada desde el formulario o enlace
        String accion = request.getParameter("accion");

        // Objetos Rectangulo para cada alcance
        Rectangulo rectanguloRequest = new Rectangulo(2, 1);
        Rectangulo rectanguloSession = new Rectangulo(3, 4);
        Rectangulo rectanguloApplication = new Rectangulo(5, 6);

        // Verifica qué acción se desea ejecutar
        if ("agregarVariables".equals(accion)) {

            // Alcance request: solo disponible durante la petición actual
            request.setAttribute("rectanguloRequest", rectanguloRequest);

            // Alcance sesión: disponible mientras dure la sesión del usuario
            HttpSession sesion = request.getSession();
            sesion.setAttribute("rectanguloSession", rectanguloSession);

            // Alcance aplicación: compartido entre todos los usuarios y sesiones
            ServletContext application = this.getServletContext();
            application.setAttribute("rectanguloApplication", rectanguloApplication);

            // Mensaje para retroalimentación en la vista
            request.setAttribute("mensaje", "Las variables fueron agregadas");

            // Redirección hacia la página principal
            request.getRequestDispatcher("index.jsp").forward(request, response);

        } else if ("listarVariables".equals(accion)) {

            // Redirige a la página que muestra las variables según su alcance
            request.getRequestDispatcher("WEB-INF/alcanceVariables.jsp").forward(request, response);

        } else {

            // Manejo de acciones desconocidas o no proporcionadas
            request.setAttribute("mensaje", "Acción no proporcionada o desconocida");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }

    }

    /**
     * Maneja solicitudes HTTP GET.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Maneja solicitudes HTTP POST.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Devuelve una descripción corta del servlet.
     */
    @Override
    public String getServletInfo() {
        return "Servlet controlador para la gestión de variables en distintos alcances";
    }

}
