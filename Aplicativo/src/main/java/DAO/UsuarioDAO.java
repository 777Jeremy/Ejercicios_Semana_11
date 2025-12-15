package DAO;

import Modelo.Usuario;

public interface UsuarioDAO {

    Usuario validarLogin(String email, String password, String rol);

}
