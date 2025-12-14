package Utils;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public class PasswordUtil {

    // Generate random salt
    public static String generateSalt() {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        return Base64.getEncoder().encodeToString(salt);
    }

    // Hash password using SHA-256 + salt
    public static String hashPassword(String password, String salt) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(Base64.getDecoder().decode(salt));
        byte[] hashBytes = md.digest(password.getBytes("UTF-8"));
        return Base64.getEncoder().encodeToString(hashBytes);
    }

    // ✅ VERIFY PASSWORD (3 PARAMETERS ONLY)
    public static boolean verifyPassword(
            String inputPassword,
            String salt,
            String storedHash) throws Exception {

        String newHash = hashPassword(inputPassword, salt);
        return newHash.equals(storedHash);
    }
}
