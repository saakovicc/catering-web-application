/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import Models.KontaktFunkcije;
import Models.kontakt;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 *
 * @author marij_x4mgzup
 */
@WebServlet(name = "KontaktServlet", urlPatterns = {"/KontaktServlet"})
public class KontaktServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet KontaktServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet KontaktServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String ime = request.getParameter("ime");
        String email = request.getParameter("email");
        String telefon = request.getParameter("telefon");
        String datumStr = request.getParameter("datum");
        String tip = request.getParameter("tip");
        String brojStr = request.getParameter("broj");
        String poruka = request.getParameter("poruka");

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date datum = sdf.parse(datumStr);
            int broj = Integer.parseInt(brojStr);

            kontakt k = new kontakt();
            k.setImePrezime(ime);
            k.setEmail(email);
            k.setTelefon(telefon);
            k.setDatum(datum);
            k.setTip(tip);
            k.setBrojOsoba(broj);
            k.setPoruka(poruka);

            KontaktFunkcije fun = new KontaktFunkcije();
            fun.dodajKontakt(k);

            request.setAttribute("poruke", "Hvala što ste nas kontaktirali! Javićemo Vam se ubrzo.");
            request.getRequestDispatcher("kontakt.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("poruke", "Došlo je do greške. Pokušajte ponovo.");
            request.getRequestDispatcher("kontakt.jsp").forward(request, response);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
