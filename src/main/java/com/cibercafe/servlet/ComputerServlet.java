package com.cibercafe.servlet;

import com.cibercafe.model.Computer;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/computers")
public class ComputerServlet extends HttpServlet {
    
    private List<Computer> computers = new ArrayList<>();
    private int nextId = 1;

    @Override
    public void init() throws ServletException {
        // Inicialización de datos de prueba
        computers.add(new Computer(nextId++, "PC-01", "Available"));
        computers.add(new Computer(nextId++, "PC-02", "In Use"));
        computers.add(new Computer(nextId++, "PC-03", "Maintenance"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Requerimiento de utilizar método GET
        request.setAttribute("computers", computers);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Requerimiento de utilizar método POST
        String name = request.getParameter("name");
        String status = request.getParameter("status");
        
        if (name != null && !name.trim().isEmpty()) {
            computers.add(new Computer(nextId++, name, status));
        }
        
        response.sendRedirect(request.getContextPath() + "/computers");
    }
}
