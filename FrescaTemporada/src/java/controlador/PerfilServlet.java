package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.Perfil;
import modelo.PerfilDAO;
import modelo.Usuario;

@WebServlet(name = "PerfilServlet", urlPatterns = {"/PerfilServlet"})
public class PerfilServlet extends HttpServlet {

    PerfilDAO dao = new PerfilDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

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
                boolean permAlimentos = request.getParameter("permAlimentos") != null;
                boolean permUsuarios = request.getParameter("permUsuarios") != null;
                boolean permAuditoria = request.getParameter("permAuditoria") != null;

                Perfil p = new Perfil();
                p.setNombre(nombre);
                p.setPermAlimentos(permAlimentos);
                p.setPermUsuarios(permUsuarios);
                p.setPermAuditoria(permAuditoria);

                dao.registrar(p);

            } else if ("Editar".equalsIgnoreCase(accion)) {
                String nombreOriginal = request.getParameter("nombreOriginal");
                // Here we edit permissions by exact name (PK)
                boolean permAlimentos = request.getParameter("permAlimentos") != null;
                boolean permUsuarios = request.getParameter("permUsuarios") != null;
                boolean permAuditoria = request.getParameter("permAuditoria") != null;

                Perfil p = new Perfil();
                p.setNombre(nombreOriginal); // Using original name as PK for update
                p.setPermAlimentos(permAlimentos);
                p.setPermUsuarios(permUsuarios);
                p.setPermAuditoria(permAuditoria);

                dao.actualizar(p);
                
                // Si el usuario se editó su propio rol, actualizamos la sesión
                if (usuarioLogueado.getRol() != null && usuarioLogueado.getRol().equalsIgnoreCase(nombreOriginal)) {
                    usuarioLogueado.setPuedeGestionarAlimentos(permAlimentos);
                    usuarioLogueado.setPuedeGestionarUsuarios(permUsuarios);
                    usuarioLogueado.setPuedeVerAuditoria(permAuditoria);
                    session.setAttribute("usuarioValido", usuarioLogueado);
                }

            } else if ("Eliminar".equalsIgnoreCase(accion)) {
                String nombre = request.getParameter("nombre");
                if (usuarioLogueado.getRol() == null || !usuarioLogueado.getRol().equalsIgnoreCase(nombre)) {
                    dao.eliminar(nombre);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("dashboard.jsp?seccion=adminPerfiles");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
