package servlet;

import service.UtilizadorService;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Utilizador;

@WebServlet("/utilizadores")
public class UtilizadorListServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		try (Connection conn = DBConnection.getConnection()) {
			UtilizadorService service = new UtilizadorService(conn);
			List<Utilizador> lista = service.listar();
			req.setAttribute("utilizadores", lista);
			req.getRequestDispatcher("/utilizadores/lista.jsp").forward(req, resp);
		} catch (Exception e) {
			throw new ServletException(e);
		}
	}
}
