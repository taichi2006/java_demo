package com.example.laptrinhweb.demo; // Sửa lại dòng này

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// Xóa dòng import murach.business.User;

@WebServlet("/emailList")
public class EmailListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String dob = request.getParameter("dob");
        String hearAbout = request.getParameter("hearAbout");
        String[] announcements = request.getParameterValues("announcements");
        String contactBy = request.getParameter("contactBy");

        // Gọi trực tiếp class User vì nó cùng nằm trong package com.example.laptrinhweb.demo
        User user = new User(firstName, lastName, email, dob, hearAbout, announcements, contactBy);
        request.setAttribute("user", user);

        String url = "/thanks.jsp";
        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}