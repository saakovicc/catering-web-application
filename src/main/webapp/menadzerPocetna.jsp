<%-- 
    Document   : menadzerPocetna
    Created on : 25. 6. 2025., 04:29:14
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="Models.korisnik"%>
<%
    korisnik ulogovan = (korisnik) session.getAttribute("ulogovan");
    if (ulogovan == null || !ulogovan.getUloga().equals("menadzer")) {
        response.sendRedirect("prijava.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="sr">
    <head>
        <meta charset="UTF-8">
        <title>Ketering Služba</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/cssAdmin.css">
    </head>
    <body>
        <%@ include file="include/navbarMenadzer.jsp" %>
        <div class="container py-5 text-center">
            <h1>Dobrodošli, <%= ulogovan.getImePrezime()%>!</h1>
            <p class="lead">Ovo je menadžerski deo aplikacije. Možete upravljati sa sledećim podacima:</p>
            <div class="container text-center">
                <div class="row">
                    <div class="col-6">
                        <a href="MenadzerHrana" class="btn btn-yinmn-blue w-100 p-3">Hrana</a>
                    </div>
                    <div class="col-6">
                        <a href="MenadzerKontakti" class="btn btn-yinmn-blue w-100 p-3">Kontakt upiti</a>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>