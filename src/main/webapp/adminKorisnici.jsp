<%-- 
    Document   : adminKorisnici
    Created on : 24. 6. 2025., 22:18:40
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Models.korisnik" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession sesija = request.getSession();
    List<korisnik> korisnici = (List<korisnik>) request.getAttribute("korisnici");
%>

<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <head>
        <meta charset="UTF-8">
        <title>Korisnici - Admin panel</title>
        <link rel="stylesheet" href="css/cssAdmin.css">
    </head>
    <body>
        <%@ include file="include/navbarAdmin.jsp" %>
        <div class="container py-5">
            <h2 class="text-center mb-4">Pregled korisnika</h2>

            <table>
                <thead class="text-center">
                    <tr>
                        <th>ID</th>
                        <th>Ime i prezime</th>
                        <th>Email</th>
                        <th>Lozinka</th>
                        <th>Adresa</th>
                        <th>Telefon</th>
                        <th>Bodovi</th>
                        <th>Uloga</th>
                        <th>Upravljanje</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (korisnici != null) {
                            for (korisnik k : korisnici) {
                    %>
                    <tr class="text-center">
                        <td><%= k.getID()%></td>
                        <td><%= k.getImePrezime()%></td>
                        <td><%= k.getEmail()%></td>
                        <td><%= k.getLozinka()%></td>
                        <td><%= k.getAdresa()%></td>
                        <td><%= k.getTelefon()%></td>
                        <td><%= k.getBodovi()%></td>
                        <td><%= k.getUloga()%></td>
                        <td>
                            <button  type="button" class="btn btn-yinmn-blue" data-bs-toggle="modal" data-bs-target="#izmenaModal-<%= k.getID()%>">Izmeni</button>
                            <a href="ObrisiKorisnika?id=<%=k.getID()%>" class="btn btn-sm btn-danger me-1" onclick="return confirm('Da li ste sigurni da želite da obrišete ovog korisnika?');">Obriši</a>
                        </td>
                    </tr>

                    <!-- Modal za izmenu korisnika -->
                <div class="modal fade" id="izmenaModal-<%= k.getID()%>" tabindex="-1" aria-labelledby="izmenaModalLabel-<%= k.getID()%>" aria-hidden="true">
                    <div class="modal-dialog">
                        <form action="IzmeniKorisnika" method="post">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title" id="izmenaModalLabel-<%= k.getID()%>">Izmena korisnika</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Zatvori"></button>
                                </div>
                                <div class="modal-body">
                                    <input type="hidden" name="id" value="<%= k.getID()%>">
                                    <div class="mb-3">
                                        <label class="form-label">Ime i prezime</label>
                                        <input type="text" class="form-control" name="ime" value="<%= k.getImePrezime()%>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Email</label>
                                        <input type="email" class="form-control" name="email" value="<%= k.getEmail()%>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Adresa</label>
                                        <input type="text" class="form-control" name="adresa" value="<%= k.getAdresa()%>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Telefon</label>
                                        <input type="text" class="form-control" name="telefon" value="<%= k.getTelefon()%>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Lozinka</label>
                                        <input type="text" class="form-control" name="lozinka" value="<%= k.getLozinka()%>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Uloga</label>
                                        <select class="form-select" name="uloga">
                                            <option value="korisnik" <%= k.getUloga().equals("korisnik") ? "selected" : ""%>>Korisnik</option>
                                            <option value="admin" <%= k.getUloga().equals("admin") ? "selected" : ""%>>Admin</option>
                                            <option value="menadzer" <%= k.getUloga().equals("menadzer") ? "selected" : ""%>>Menadžer</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="submit" class="btn btn-yinmn-blue">Sačuvaj</button>
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Otkaži</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="8" class="text-center">Nema korisnika za prikaz.</td>
                </tr>
                <% }%>
                </tbody>
            </table>
        </div>
    <script src="<%= request.getContextPath()%>/js/bootstrap.bundle.min.js"></script>
    </body>
</html>