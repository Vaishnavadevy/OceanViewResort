

/* package com.oceanview.controller;
import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.authenticate(email, password);

        if (user != null) {
            // Store the full user object in session for JSP usage
            HttpSession session = request.getSession();
            session.setAttribute("LoggedInUser", user.getUsername());
        session.setAttribute("LoggedInRole", user.getRole());// store entire user object

            System.out.println("ROLE FROM DB: " + user.getRole());
            System.out.println("Login Success");
            System.out.println("Role: " + user.getRole());
            
               // Redirect based on role
            if("admin".equals(user.getRole())){
            response.sendRedirect("adminDashboard.jsp");
        }
        else if("receptionist".equals(user.getRole())){
            response.sendRedirect("receptionistDashboard.jsp");
        }
        else{
            response.sendRedirect("userDashboard.jsp");
        }

    } else {
        response.sendRedirect("login.jsp?error=1");
    }
}
}
 */   

package com.oceanview.controller;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/*
 * @author LKProfessionals
*/


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

 protected void doPost(HttpServletRequest request,
         HttpServletResponse response)
         throws ServletException, IOException {

     String email = request.getParameter("email");
     String password = request.getParameter("password");

     UserDAO dao = new UserDAO();
     User user = dao.authenticate(email,password);

     if(user != null){

         HttpSession session = request.getSession();
         session.setAttribute("user", user);

         String role = user.getRole().trim().toLowerCase();

         System.out.println("LOGIN ROLE = " + role);

         if("admin".equals(role)){
             response.sendRedirect("adminDashboard.jsp");

         }else if("receptionist".equals(role)){
             response.sendRedirect("receptionistDashboard.jsp");

         }else{
             response.sendRedirect("userDashboard.jsp");
         }

     }else{
         response.sendRedirect("error.jsp");
     }
 }
}



/*
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

 protected void doPost(HttpServletRequest request,
         HttpServletResponse response)
         throws ServletException, IOException {

     String email = request.getParameter("email");
     String password = request.getParameter("password");

     UserDAO dao = new UserDAO();
     User user = dao.authenticate(email,password);

     if(user != null){

         System.out.println("Login Success");
         System.out.println("Role: " + user.getRole());

         HttpSession session = request.getSession();
         session.setAttribute("username", user.getUsername());
         session.setAttribute("role", user.getRole());

         session.setAttribute("user", user);
         
         if("admin".equalsIgnoreCase(user.getRole())){
             response.sendRedirect("adminDashboard.jsp");
         }else if("receptionist".equalsIgnoreCase(user.getRole())){
             response.sendRedirect("receptionistDashboard.jsp");
         }else{
             response.sendRedirect("userDashboard.jsp");
         }

     }else{
         response.sendRedirect("login.jsp?error=1");
     }
 }
}
*/