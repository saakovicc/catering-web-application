<%-- 
    Document   : profil
    Created on : 24. 6. 2025., 00:37:38
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="Models.korisnik"%>
<%@include file="include/head.jsp"%>
<%
    korisnik ulogovan = (korisnik) session.getAttribute("ulogovan");
    if (ulogovan == null) {
        response.sendRedirect("prijava.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Profil</title>
    <link rel="stylesheet" href="css/profil.css">
</head>
<body>
<%@ include file="include/navbar.jsp" %>

<div class="container profil-container">
    <h2 class="text-center mb-4">Moj profil</h2>
    <div class="profil-kartica">
        <p><strong>Ime i prezime:</strong> <%= ulogovan.getImePrezime() %></p>
        <p><strong>Email:</strong> <%= ulogovan.getEmail() %></p>
        <p><strong>Adresa:</strong> <%= ulogovan.getAdresa() %></p>
        <p><strong>Telefon:</strong> <%= ulogovan.getTelefon() %></p>
        <p><strong>Bodovi:</strong> <%= ulogovan.getBodovi() %></p>
    </div>

    <div class="text-center mt-4">
        <form action="OdjavaServlet" method="post">
            <button type="submit" class="btn btn-yinmn-blue px-4 py-2">Odjavi se</button>
        </form>
    </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>