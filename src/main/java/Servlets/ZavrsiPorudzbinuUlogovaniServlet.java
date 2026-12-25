/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import Models.KorisnikFunkcije;
import Models.Korpa;
import Models.ZavrsiPorudzbinu;
import Models.korisnik;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;

/**
 *
 * @author marij_x4mgzup
 */
@WebServlet("/ZavrsiPorudzbinuUlogovani")
public class ZavrsiPorudzbinuUlogovaniServlet extends HttpServlet {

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
            out.println("<title>Servlet ZavrsiPorudzbinuUlogovaniServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ZavrsiPorudzbinuUlogovaniServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession sesija = request.getSession();
        korisnik ulogovan = (korisnik) sesija.getAttribute("ulogovan");
        List<Korpa> korpa = (List<Korpa>) sesija.getAttribute("korpa");
        ulogovan.setBodovi(0);

        if (ulogovan != null && korpa != null && !korpa.isEmpty()) {
            ZavrsiPorudzbinu zavrsi = new ZavrsiPorudzbinu();
            boolean uspesno = zavrsi.sacuvajPorudzbinu(ulogovan.getID(), korpa);

            if (uspesno) {
                
                int noviBrojBodova = ulogovan.getBodovi() + 50;

                KorisnikFunkcije azuriraj = new KorisnikFunkcije();
                azuriraj.azurirajBodove(ulogovan.getEmail(), noviBrojBodova);

                sesija.removeAttribute("korpa");

                
                sesija.setAttribute("ulogovan", ulogovan);

                response.sendRedirect("uspesnaPorudzbina.jsp");
            } else {
                response.sendRedirect("greska.jsp");
            }
        } else {
            response.sendRedirect("index.jsp");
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
