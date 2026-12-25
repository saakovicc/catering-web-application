<%-- 
    Document   : menadzerKontakt
    Created on : 25. 6. 2025., 04:36:11
    Author     : marij_x4mgzup
--%>

<%@page import="java.util.List"%>
<%@page import="Models.kontakt"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    HttpSession sesija = request.getSession();
    List<kontakt> kontakti = (List<kontakt>) request.getAttribute("kontakti");
%>

<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <head>
        <meta charset="UTF-8">
        <title>Upiti - Menadzer panel</title>
        <link rel="stylesheet" href="css/cssAdmin.css">
    </head>
    <body>
    <%@ include file="include/navbarMenadzer.jsp" %>
        <div class="container py-5">
            <h2 class="text-center mb-4">Pregled upita</h2>

            <table>
                <thead class="text-center">
                    <tr>
                        <th>ID</th>
                        <th>Ime i prezime</th>
                        <th>Email</th>
                        <th>Telefon</th>
                        <th>Datum</th>
                        <th>Tip</th>
                        <th>Broj osoba</th>
                        <th>Poruka</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (kontakti != null) {
                            for (kontakt k : kontakti) {
                    %>
                    <tr class="text-center">
                        <td><%= k.getID()%></td>
                        <td><%= k.getImePrezime()%></td>
                        <td><%= k.getEmail()%></td>
                        <td><%= k.getTelefon()%></td>
                        <td><%= k.getDatum()%></td>
                        <td><%= k.getTip()%></td>
                        <td><%= k.getBrojOsoba()%></td>
                        <td><%= k.getPoruka()%></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="8" class="text-center">Nema upita za prikaz.</td>
                    </tr>
                    <% }%>
                </tbody>
            </table>
        </div>
    </body>
</html>