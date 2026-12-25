<%--
    Document   : adminPorudzbine
    Created on : 25. 6. 2025., 01:14:14
    Author     : marij_x4mgzup
--%>

<%@page import="Models.ulogovaniporudzbina"%>
<%@page import="Models.porudzbina"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    HttpSession sesija = request.getSession();
    List<ulogovaniporudzbina> ulogovaniporudzbine = (List<ulogovaniporudzbina>) request.getAttribute("ulogovaniporudzbine");
    List<porudzbina> porudzbine = (List<porudzbina>) request.getAttribute("porudzbine");
%>

<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <head>
        <meta charset="UTF-8">
        <title>Porudzbine - Admin panel</title>
        <link rel="stylesheet" href="css/cssAdmin.css">
    </head>
    <body>
        <%@ include file="include/navbarAdmin.jsp" %>
        <h2 class="text-center mb-4">Pregled porudzbina</h2>
        
        <div class="container py-5">
            <h3>Pregled porudzbina korisnika koji su registrovani</h3>
            <table>
                <thead class="text-center">
                    <tr>
                        <th>ID</th>
                        <th>KorisnikID</th>
                        <th>Naručena hrana</th>
                        <th>Ukupna Cena</th>
                        <th>Upravljanje</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (ulogovaniporudzbine != null) {
                            for (ulogovaniporudzbina u : ulogovaniporudzbine) {
                    %>
                    <tr class="text-center">
                        <td><%= u.getID()%></td>
                        <td><%= u.getKorisnikID()%></td>
                        <td><%= u.getNarucenaHrana()%></td>
                        <td><%= u.getUkupnaCena()%></td>
                        <td>
                            <a href="ObrisiUlogovaniPorudzbina?id=<%=u.getID()%>" class="btn btn-sm btn-danger me-1" onclick="return confirm('Da li ste sigurni da je ova porudžbina završena?');">Završi porudžbinu</a>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="8" class="text-center">Nema porudzbina za prikaz.</td>
                    </tr>
                    <% }%>
                </tbody>
            </table>
        </div>

        <div class="container py-5">
            <h3>Pregled porudzbina korisnika koji nisu registrovani</h3>
            <table>
                <thead class="text-center">
                    <tr>
                        <th>ID</th>
                        <th>Ime i prezime</th>
                        <th>Adresa</th>
                        <th>Telefon</th>
                        <th>Naručena hrana</th>
                        <th>Ukupna Cena</th>
                        <th>Upravljanje</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (porudzbine != null) {
                            for (porudzbina p : porudzbine) {
                    %>
                    <tr class="text-center">
                        <td><%= p.getID()%></td>
                        <td><%= p.getImePrezime()%></td>
                        <td><%= p.getAdresa()%></td>
                        <td><%= p.getTelefon()%></td>
                        <td><%= p.getNarucenaHrana()%></td>
                        <td><%= p.getUkupnaCena()%></td>
                        <td>
                            <a href="ObrisiPorudzbina?id=<%=p.getID()%>" class="btn btn-sm btn-danger me-1" onclick="return confirm('Da li ste sigurni da je ova porudžbina završena?');">Završi porudžbinu</a>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="8" class="text-center">Nema porudzbina za prikaz.</td>
                    </tr>
                    <% }%>
                </tbody>
            </table>
        </div>
    </body>
</html>