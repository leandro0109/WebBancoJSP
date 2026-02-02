package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Utilizador;

public class UtilizadorDAO {
	private Connection conn;

	public UtilizadorDAO(Connection conn) {
		this.conn = conn;
	}

	
	// LISTAR
	public List<Utilizador> listar() throws SQLException {

		List<Utilizador> lista = new ArrayList<>();

		String sql = "SELECT idUtilizador, nome, nivel, senha FROM utilizadores";

		try (Statement stmt = conn.createStatement();
			ResultSet rs = stmt.executeQuery(sql)) {

			while (rs.next()) {

				Utilizador u = new Utilizador();
				u.setId(rs.getInt("idUtilizador"));
				u.setNome(rs.getString("nome"));
				u.setNivel(rs.getString("nivel"));
				u.setSenha(rs.getString("senha"));
				
				lista.add(u);
			}
		}
		
		return lista;
	}
	
	// INSERIR
	public void inserir(Utilizador u) throws SQLException {
		String sql = "INSERT INTO utilizadores (nome, senha, nivel) VALUES (?,?,?)";
		
		try(PreparedStatement stmt = conn.prepareStatement(sql)){
			stmt.setString(1, u.getNome());
			stmt.setString(2, u.getSenha());
			stmt.setString(3, u.getNivel());
			stmt.executeUpdate();
		}
	}
	
	// APAGAR
	public void apagar(int id) throws SQLException {
		String sql = "DELETE FROM utilizadores WHERE idUtilizador=?";
		
		try(PreparedStatement stmt = conn.prepareStatement(sql)){
			stmt.setInt(1, id);
			stmt.executeUpdate();
		}
	}
	
	// ATUALIZAR 
	public void atualizar(Utilizador u) throws SQLException {
		
		String sql = "UPDATE utilizadores SET nome=?, senha=?, nivel=? WHERE idUtilizador=?";

		try(PreparedStatement stmt = conn.prepareStatement(sql)){
			stmt.setString(1, u.getNome());
			stmt.setString(2, u.getSenha());
			stmt.setString(3, u.getNivel());
			stmt.setInt(4, u.getId());
			stmt.executeUpdate();
		}
	}
	
	// BUSCAR ID
	public Utilizador buscarPorId(int id) throws SQLException {
		
		String sql = "SELECT * FROM utilizadores where idUtilizador=?";

		try(PreparedStatement stmt = conn.prepareStatement(sql)){
			stmt.setInt(1, id);
			
			try(ResultSet rs = stmt.executeQuery()){
				if(rs.next()) {
					Utilizador u = new Utilizador();
					u.setId(rs.getInt("idUtilizador"));
					u.setNome(rs.getString("nome"));
					u.setSenha(rs.getString("senha"));
					u.setNivel(rs.getString("nivel"));
					return u;
				}
				return null;
			}
		}	
	}
}
