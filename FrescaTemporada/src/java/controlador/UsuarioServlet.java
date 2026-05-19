package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.Usuario;
import modelo.UsuarioDAO;

@WebServlet(name = "UsuarioServlet", urlPatterns = {"/UsuarioServlet"})
public class UsuarioServlet extends HttpServlet {

 UsuarioDAO dao = new UsuarioDAO();

 @Override
 protected void doPost(HttpServletRequest request, HttpServletResponse response)
 throws ServletException, IOException {

 request.setCharacterEncoding("UTF-8");

 // Verificación de seguridad dinámica
 HttpSession session = request.getSession();
 Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioValido");
 if (usuarioLogueado == null || !usuarioLogueado.isPuedeGestionarUsuarios()) {
 response.sendRedirect("dashboard.jsp");
 return;
 }

 String accion = request.getParameter("accion");

        try {
            if ("Agregar".equalsIgnoreCase(accion)) {
                String nombre = request.getParameter("nombre");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String rol = request.getParameter("rol");

                Usuario nuevoUsuario = new Usuario();
                nuevoUsuario.setNombre(nombre);
                nuevoUsuario.setEmail(email);
                nuevoUsuario.setPassword(password);
                nuevoUsuario.setRol(rol);

                dao.registrar(nuevoUsuario);

            } else if ("Editar".equalsIgnoreCase(accion)) {
 int id = Integer.parseInt(request.getParameter("id"));
 String nombre = request.getParameter("nombre");
 String email = request.getParameter("email");
 String rol = request.getParameter("rol");

 Usuario userActualizado = new Usuario();
 userActualizado.setIdUsuario(id);
 userActualizado.setNombre(nombre);
 userActualizado.setEmail(email);
 userActualizado.setRol(rol);

 dao.actualizar(userActualizado);
 
 // Si el usuario se editó a sí mismo, actualizamos la sesión
 if (usuarioLogueado.getIdUsuario() == id) {
 usuarioLogueado.setNombre(nombre);
 usuarioLogueado.setEmail(email);
 usuarioLogueado.setRol(rol);
 session.setAttribute("usuarioValido", usuarioLogueado);
 }

 } else if ("Eliminar".equalsIgnoreCase(accion)) {
 int id = Integer.parseInt(request.getParameter("id"));
 // Protegemos para que un admin no se borre a sí mismo accidentalmente
 if (usuarioLogueado.getIdUsuario() != id) {
 dao.eliminar(id);
 }
 }
 } catch (Exception e) {
 e.printStackTrace();
 }

 // Redirigir de vuelta al dashboard y abrir la pestaña de usuarios
 response.sendRedirect("dashboard.jsp?seccion=adminUsuarios");
 }

 @Override
 protected void doGet(HttpServletRequest request, HttpServletResponse response)
 throws ServletException, IOException {
 doPost(request, response);
 }
}