package services;

import dao.AuthDAO;
import dto.AuthUserDTO;
import java.sql.SQLException;

public class AuthService {

    private AuthDAO authDAO;

    public AuthService() {
        authDAO = new AuthDAO();
    }

    public AuthUserDTO login(String email, String password)
            throws SQLException {

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {
            throw new IllegalArgumentException(
                "Email and password are required."
            );
        }

        return authDAO.login(email.trim(), password);
    }
}