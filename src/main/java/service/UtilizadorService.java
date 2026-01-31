package service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import dao.UtilizadorDAO;
import model.Utilizador;

public class UtilizadorService {

	private UtilizadorDAO dao;

	public UtilizadorService(Connection conn) {
		this.dao = new UtilizadorDAO(conn);
	}
	
	// LOGIN
	public Utilizador login(String nome, String senha) throws Exception {
		System.out.println("🔐 LOGIN - Iniciado");
	    System.out.println("👤 Nome inserido: '" + nome + "'");
	    System.out.println("🔑 Senha inserida (RAW): '" + senha + "'");
		String hash = gerarHash(senha);
		List<Utilizador> users = dao.listar();
		for(Utilizador u : users) {
			if(u.getNome().equals(nome) && u.getSenha().equals(hash)) {
				return u;
			}
		}
		return null;
	}
	
	// HASH
	public static String gerarHash(String senha) throws NoSuchAlgorithmException {
		
		MessageDigest digest = MessageDigest.getInstance("SHA-256"); // criar instancia do algoritmo
		
		byte[] hash = digest.digest(senha.trim().getBytes(StandardCharsets.UTF_8)); // converte senha em bytes para gerar o hash
		StringBuilder hex = new StringBuilder();
		for(byte b : hash) {
			hex.append(String.format("%02x", b));
		}
		
		return hex.toString();
	}
	
	// LISTAR CLIENTES
	public List<Utilizador> listar() throws SQLException {
		
		return dao.listar();
	}
	
	// CRIAR UTILIZADOR
	public void criarUtilizador(Utilizador u) throws Exception {
		u.setSenha(gerarHash(u.getSenha()));
		dao.inserir(u);
	}
	
	// APAGAR
	public void apagarUtilizador(int id) throws SQLException {
		dao.apagar(id);
	}
	
	// EDITAR
	public void atualizar(Utilizador u) throws Exception {
		u.setSenha(gerarHash(u.getSenha()));
		dao.atualizar(u);
	}
	
	public Utilizador buscarPorId(int id) throws SQLException {
		return dao.buscarPorId(id);
	}
}
