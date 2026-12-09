package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import dto.AuthUserDTO;
import interfaces.IAuth;
import utils.DBConnection;

public class AuthDAO implements IAuth {

    @Override
    public AuthUserDTO login(String email, String password)
            throws SQLException {

        String sql = "SELECT UserId, FirstName, LastName, Email, "
                   + "PasswordHash, RoleId "
                   + "FROM `user` "
                   + "WHERE Email = ? AND Status = 'Active'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    return null;
                }

                // Retrieve user details
                int userId = rs.getInt("UserId");
                String firstName = rs.getString("FirstName");
                String lastName = rs.getString("LastName");
                String userEmail = rs.getString("Email");
                String storedPassword = rs.getString("PasswordHash");
                int roleId = rs.getInt("RoleId");

                // Verify password (BCrypt hash or legacy plain-text)
                if (storedPassword == null
                        || storedPassword.isEmpty()) {
                    return null;
                }

                boolean passwordMatched = false;

                if (storedPassword.startsWith("$2a$")
                        || storedPassword.startsWith("$2b$")
                        || storedPassword.startsWith("$2y$")) {
                    String normalizedHash = storedPassword.startsWith("$2a$")
                            ? storedPassword
                            : "$2a$" + storedPassword.substring(4);
                    try {
                        passwordMatched =
                                BCrypt.checkpw(password, normalizedHash);
                    } catch (IllegalArgumentException e) {
                        // Invalid or malformed stored BCrypt hash
                        return null;
                    }
                } else {
                    passwordMatched = password.equals(storedPassword);
                }

                if (!passwordMatched) {
                    return null;
                }

                // Return authenticated user details
                return new AuthUserDTO(
                    userId,
                    firstName,
                    lastName,
                    userEmail,
                    roleId
                );
            }
        }
    }
}