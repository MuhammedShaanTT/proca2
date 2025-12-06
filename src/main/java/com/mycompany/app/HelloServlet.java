package com.mycompany.app;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class HelloServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");

        // Validation
        if (name == null || name.trim().isEmpty()) {
            req.setAttribute("error", "Please enter your name!");
        } else {
            req.setAttribute("message", "Welcome " + name + "! This message is generated dynamically from the Servlet.");
        }

        req.getRequestDispatcher("hello.jsp").forward(req, resp);
    }
}
