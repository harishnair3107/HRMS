package utils;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Base64;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;

/**
 * Sends mail straight over SMTP to Gmail (smtp.gmail.com, port 465, SSL). No extra jars needed.
 * The Gmail address and app password are set in the two constants below.
 * Do not commit this file to Git or share it, because it contains the password.
 */
public final class EmailUtil {

    private static final Logger LOG = Logger.getLogger(EmailUtil.class.getName());
    private static final String HOST = "smtp.gmail.com";
    private static final int PORT = 465;

    private static final String MAIL_USERNAME = "userforpes3107@gmail.com";
    private static final String MAIL_APP_PASSWORD = "cktd ocbx eopj syop";

    private static final ExecutorService MAIL_EXECUTOR = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "mail-sender");
        t.setDaemon(true);
        return t;
    });

    private EmailUtil() { }

    private static String b64(String text) {
        return Base64.getEncoder().encodeToString(text.getBytes(StandardCharsets.UTF_8));
    }

    /** Reads one SMTP reply (it may span several lines) and returns its last line. */
    private static String readReply(BufferedReader in) throws IOException {
        String line;
        do {
            line = in.readLine();
            if (line == null) throw new IOException("SMTP server closed the connection.");
        } while (line.length() > 3 && line.charAt(3) == '-');
        return line;
    }

    private static void expect(BufferedReader in, String code) throws IOException {
        String line = readReply(in);
        if (!line.startsWith(code))
            throw new IOException("SMTP error, expected " + code + " but got: " + line);
    }

    private static void command(BufferedWriter out, String text) throws IOException {
        out.write(text + "\r\n");
        out.flush();
    }

    public static void send(String to, String subject, String body) throws IOException {
        String username = MAIL_USERNAME;
        if (to == null || !to.matches("[^\\s@<>\"]+@[^\\s@<>\"]+\\.[^\\s@<>\"]+"))
            throw new IllegalArgumentException("Invalid recipient email address.");
        String password = MAIL_APP_PASSWORD;

        try (SSLSocket socket = (SSLSocket) SSLSocketFactory.getDefault().createSocket(HOST, PORT)) {
            socket.setSoTimeout(15000);
            SSLParameters params = socket.getSSLParameters();
            params.setEndpointIdentificationAlgorithm("HTTPS"); // checks the server certificate name
            socket.setSSLParameters(params);
            socket.startHandshake();

            BufferedReader in = new BufferedReader(
                    new InputStreamReader(socket.getInputStream(), StandardCharsets.UTF_8));
            BufferedWriter out = new BufferedWriter(
                    new OutputStreamWriter(socket.getOutputStream(), StandardCharsets.UTF_8));

            expect(in, "220");
            command(out, "EHLO localhost");
            expect(in, "250");
            command(out, "AUTH LOGIN");
            expect(in, "334");
            command(out, b64(username));
            expect(in, "334");
            command(out, b64(password));
            expect(in, "235");
            command(out, "MAIL FROM:<" + username + ">");
            expect(in, "250");
            command(out, "RCPT TO:<" + to + ">");
            expect(in, "250");
            command(out, "DATA");
            expect(in, "354");

            String domain = username.substring(username.indexOf('@') + 1);
            String mimeBody = Base64.getMimeEncoder(76, new byte[] { '\r', '\n' })
                    .encodeToString(body.getBytes(StandardCharsets.UTF_8));
            out.write("From: " + username + "\r\n");
            out.write("To: " + to + "\r\n");
            out.write("Subject: =?UTF-8?B?" + b64(subject) + "?=\r\n");
            out.write("Date: " + ZonedDateTime.now().format(DateTimeFormatter.RFC_1123_DATE_TIME) + "\r\n");
            out.write("Message-ID: <" + UUID.randomUUID() + "@" + domain + ">\r\n");
            out.write("MIME-Version: 1.0\r\n");
            out.write("Content-Type: text/plain; charset=UTF-8\r\n");
            out.write("Content-Transfer-Encoding: base64\r\n\r\n");
            out.write(mimeBody + "\r\n.\r\n");
            out.flush();
            expect(in, "250");

            command(out, "QUIT");
        }
    }

    /** Sends the login details in the background so adding an employee never waits for SMTP. */
    public static void sendWelcomeEmailAsync(String to, String firstName, String plainPassword, String loginUrl) {
        String body = "Hello " + firstName + ",\n\n"
                + "Your HRMS account has been created. Use these details to sign in:\n\n"
                + "Login page: " + loginUrl + "\n"
                + "Email: " + to + "\n"
                + "Password: " + plainPassword + "\n\n"
                + "For your security, please change your password after your first login "
                + "and do not share this email.\n";
        MAIL_EXECUTOR.submit(() -> {
            try {
                send(to, "Your HRMS login details", body);
            } catch (Exception e) {
                // never log the password or the message body
                LOG.log(Level.WARNING, "Could not send welcome email to " + to, e);
            }
        });
    }
}