package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Utilizador;
import service.UtilizadorService;
import util.DBConnection;

@WebServlet("/utilizadores/criar")
public class UtilizadorCreateServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// CRIAR NOVO UTILIZADOR
		try{
			Utilizador u = new Utilizador();
			u.setNome(req.getParameter("nome"));
			u.setSenha(UtilizadorService.gerarHash(req.getParameter("senha")));
			u.setNivel(req.getParameter("nivel"));
			
			UtilizadorService service = new UtilizadorService(DBConnection.getConnection());
			service.criarUtilizador(u);
			
			resp.sendRedirect(req.getContextPath() + "/utilizadores");
			
		} catch(Exception e) {
			throw new ServletException(e);
		}
	}
}
