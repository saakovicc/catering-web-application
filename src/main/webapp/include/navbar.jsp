<%@page import="Models.korisnik"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar custom-navbar">
    <div class="container text-center">
        <div class="col">
            <a class="navbar-brand" href="index.jsp"> <img src="images/logo.jpeg" alt="Logo" style="height: 50px; width: auto; border-radius: 5px;">
        </div>
        <div class="col">
            <a>
        </div>
        <div class="col">
            <a class="nav-link" href="index.jsp">Početna</a>
        </div>
        <div class="col">
            <a class="nav-link" href="slatkiMeni.jsp">Slatka jela</a>
        </div>
        <div class="col">
            <a class="nav-link" href="slaniMeni.jsp">Slana jela</a>
        </div>
        <div class="col">
            <a class="nav-link" href="korpa.jsp"><i class="bi bi-bag"></i></a>
        </div>
       <% if (session.getAttribute("ulogovan") == null) { %>
            <div class="col">
            <a class="nav-link" href="prijava.jsp">Prijava</a></div>
        <% } else { %>
            <div class="col">
            <a class="nav-link" href="profil.jsp"><i class="bi bi-person"></i></a></div>
        <% } %>
    </div>
</nav>