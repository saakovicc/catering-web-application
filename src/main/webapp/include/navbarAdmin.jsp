<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar navbar-expand-lg navbar-dark admin-navbar">
    <div class="container-fluid">
        <a class="navbar-brand" href="adminPocetna.jsp">Admin Panel</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="AdminKorisnici">Korisnici</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="AdminHrana">Hrana</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="AdminPorudzbine">Porudžbine</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="AdminKontakt">Upiti</a>
                </li>
                <li class="nav-item">
                    <form action="OdjavaServlet" method="post">
                        <button type="submit" class="btn btn-sm btn-light ms-3">Odjavi se</button>
                    </form>
                </li>
            </ul>
        </div>
    </div>
</nav>