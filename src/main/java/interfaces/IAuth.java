package interfaces;

import dto.AuthUserDTO;
import java.sql.SQLException;

public interface IAuth {
    AuthUserDTO login(String email, String password)
            throws SQLException;
}