package controller;

import dto.*;
import services.AdminTrainingService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.nio.file.*;
import java.sql.SQLException;
import java.util.UUID;

@WebServlet("/admin/training")
@MultipartConfig(maxFileSize = 4 * 1024 * 1024)
public class AdminTrainingController extends HttpServlet {
    private final AdminTrainingService service = new AdminTrainingService();

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s != null && "Admin".equalsIgnoreCase(String.valueOf(s.getAttribute("role")));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if (!isAdmin(req)) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        String view;
        try {
            switch (String.valueOf(req.getParameter("action"))) {
                case "type" -> {
                    req.setAttribute("type", service.type(num(req.getParameter("id"))));
                    view = "adminTrainingType";
                }
                case "trainer" -> {
                    req.setAttribute("trainer", service.trainer(num(req.getParameter("id"))));
                    req.setAttribute("roles", service.roles());
                    view = "adminTrainer";
                }
                default -> {
                    req.setAttribute("types", service.types());
                    req.setAttribute("trainers", service.trainers());
                    view = "adminTrainingList";
                }
            }
        } catch (SQLException e) { throw new ServletException(e); }
        req.getRequestDispatcher("/WEB-INF/views/" + view + ".jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if (!isAdmin(req)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        req.setCharacterEncoding("UTF-8");
        String back = "list";
        try {
            int id = num(req.getParameter("id"));
            switch (String.valueOf(req.getParameter("op"))) {
                case "saveType" -> {
                    back = "type&id=" + id;
                    service.saveType(new TrainingTypeDTO(id, req.getParameter("name"),
                            req.getParameter("description"), req.getParameter("status")));
                }
                case "saveTrainer" -> {
                    back = "trainer&id=" + id;
                    String phone = req.getParameter("phone");
                    if (phone == null || !phone.matches("\\d{7,15}"))
                        throw new IllegalArgumentException("Phone must be 7 to 15 digits.");
                    service.saveTrainer(new TrainerDTO(id, req.getParameter("firstName"),
                            req.getParameter("lastName"), req.getParameter("role"), req.getParameter("email"),
                            req.getParameter("description"), req.getParameter("status"),
                            Long.parseLong(phone), upload(req)));
                }
                case "deleteType" -> service.deleteType(id);
                case "deleteTrainer" -> service.deleteTrainer(id);
                default -> throw new IllegalArgumentException("Unknown action.");
            }
            req.getSession().setAttribute("msg", "Saved successfully.");
            if (req.getParameter("op").startsWith("delete")) req.getSession().setAttribute("msg", "Record deleted.");
            back = "list";
        } catch (SQLException e) {
            throw new ServletException(e);
        } catch (IllegalArgumentException | IllegalStateException e) {
            req.getSession().setAttribute("error", e instanceof IllegalStateException
                    ? "Image must be under 4 MB." : e.getMessage());
        }
        res.sendRedirect(req.getContextPath() + "/admin/training?action=" + back);
    }

    /** Saves the chosen image and returns its file name, or null if none was chosen. */
    private String upload(HttpServletRequest req) throws ServletException, IOException {
        Part part = req.getPart("image");
        if (part == null || part.getSize() == 0) return null;
        String original = String.valueOf(part.getSubmittedFileName()).toLowerCase();
        if (!original.matches(".*\\.(jpg|jpeg|png|gif|webp)"))
            throw new IllegalArgumentException("Choose a JPG, PNG, GIF or WEBP image.");
        String name = UUID.randomUUID() + original.substring(original.lastIndexOf('.'));
        Path folder = Paths.get(getServletContext().getRealPath("/Content/uploads"));
        Files.createDirectories(folder);
        part.write(folder.resolve(name).toString());
        return name;
    }

    private int num(String v) {
        return v == null || v.isEmpty() ? 0 : Integer.parseInt(v);
    }
}
