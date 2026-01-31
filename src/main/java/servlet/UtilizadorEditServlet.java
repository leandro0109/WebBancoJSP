package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Utilizador;
import service.UtilizadorService;
import util.DBConnection;

@WebServlet("/utilizadores/editar")
public class UtilizadorEditServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
		
		String id = req.getParameter("id");
		
		if(id==null) {
			resp.sendRedirect(req.getContextPath() + "/utilizadores");
			return;
		}
		
		try(Connection conn=DBConnection.getConnection()){
			
			UtilizadorService service = new UtilizadorService(conn);
			Utilizador u = service.buscarPorId(Integer.parseInt(id));
			
			if(u==null) {
				resp.sendRedirect(req.getContextPath() + "/utilizadores");
				return;
			}
			
			req.setAttribute("utilizador", u);
			req.getRequestDispatcher("/utilizadores/editar.jsp").forward(req, resp);
			
			
		} catch(Exception e) {
			throw new ServletException(e);
		}
	}
		
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException {
			 
			try(Connection conn = DBConnection.getConnection()){
				UtilizadorService service = new UtilizadorService(conn);
				Utilizador u = new Utilizador();
				
				u.setId(Integer.parseInt(req.getParameter("id")));
				u.setNome(req.getParameter("nome"));
				String senha = req.getParameter("senha");
				if(senha != null && !senha.isEmpty()) {
					u.setSenha(UtilizadorService.gerarHash(senha));
				} else {
					Utilizador ex = service.buscarPorId(u.getId());
					u.setSenha(ex.getSenha());
				}
				u.setNivel(req.getParameter("nivel"));
				service.atualizar(u);
				resp.sendRedirect(req.getContextPath() + "/utilizadores");
				
			} catch (Exception e) {
				throw new ServletException(e);
			}
		}
	}

