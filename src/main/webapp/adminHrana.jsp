<%-- 
    Document   : adminHrana
    Created on : 25. 6. 2025., 03:36:03
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Models.hrana" %>
<%@ include file="include/navbarAdmin.jsp" %>
<%@ include file="include/head.jsp" %>
<%
    List<hrana> jela = (List<hrana>) request.getAttribute("jela");
%>

<!DOCTYPE html>
<html lang="sr">
    <head>
        <meta charset="UTF-8">
        <title>Hrana - Admin panel</title>
        <link rel="stylesheet" href="css/cssAdmin.css">
    </head>
    <body>
        <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Pregled hrane</h2>
                <button class="btn btn-yinmn-blue" data-bs-toggle="modal" data-bs-target="#dodajModal">+ Dodaj novo jelo</button>
            </div>

            <!-- Modal za dodavanje nove hrane -->
            <div class="modal fade" id="dodajModal" tabindex="-1" aria-labelledby="dodajModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <form action="DodajHranu" method="post">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Dodaj novo jelo</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Zatvori"></button>
                            </div>
                            <div class="modal-body">
                                <div class="mb-3">
                                    <label class="form-label">Naziv</label>
                                    <input type="text" name="naziv" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Opis</label>
                                    <textarea name="opis" class="form-control" rows="3" required></textarea>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Cena</label>
                                    <input type="number" name="cena" step="1" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Kategorija</label>
                                    <select name="kategorija" class="form-select" required>
                                        <option value="slano">Slano</option>
                                        <option value="slatko">Slatko</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Slika (ime fajla)</label>
                                    <input type="text" name="slika" class="form-control" required>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="submit" class="btn btn-yinmn-blue">Dodaj jelo</button>
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Otkaži</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <table>
                <thead class="text-center">
                    <tr>
                        <th>ID</th>
                        <th>Naziv</th>
                        <th>Opis</th>
                        <th>Cena</th>
                        <th>Kategorija</th>
                        <th>Slika</th>
                        <th>Upravljanje</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (jela != null && !jela.isEmpty()) {
                            for (hrana h : jela) {
                    %>
                    <tr class="text-center">
                        <td><%= h.getID()%></td>
                        <td><%= h.getNaziv()%></td>
                        <td><%= h.getOpis()%></td>
                        <td><%= h.getCena()%> RSD</td>
                        <td><%= h.getKategorija()%></td>
                        <td>
                            <img src="images/<%= h.getSlika()%>" style="height: 60px; border-radius: 6px;">
                        </td>
                        <td>
                            <button type="button" class="btn btn-yinmn-blue" data-bs-toggle="modal" data-bs-target="#izmenaModal-<%= h.getID()%>">Izmeni</button>
                            <a href="ObrisiHranu?id=<%= h.getID()%>" onclick="return confirm('Da li ste sigurni da želite da obrišete ovo jelo?')" class="btn btn-sm btn-danger">Obriši</a>
                        </td>
                    </tr>


                <div class="modal fade" id="izmenaModal-<%= h.getID()%>" tabindex="-1"
                     aria-labelledby="modalLabel-<%= h.getID()%>" aria-hidden="true">
                    <div class="modal-dialog">
                        <form action="IzmeniHranu" method="post">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title">Izmena jela</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Zatvori"></button>
                                </div>
                                <div class="modal-body">
                                    <input type="hidden" name="id" value="<%= h.getID()%>">

                                    <div class="mb-3">
                                        <label class="form-label">Naziv</label>
                                        <input type="text" name="naziv" value="<%= h.getNaziv()%>" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Opis</label>
                                        <textarea name="opis" class="form-control" rows="3" required><%= h.getOpis()%></textarea>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Cena</label>
                                        <input type="number" name="cena" step="1" value="<%= h.getCena()%>" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Kategorija</label>
                                        <select name="kategorija" class="form-select" required>
                                            <option value="slatko" <%= h.getKategorija().equals("slatko") ? "selected" : ""%>>Slatko</option>
                                            <option value="slano" <%= h.getKategorija().equals("slano") ? "selected" : ""%>>Slano</option>
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Slika (ime fajla)</label>
                                        <input type="text" name="slika" value="<%= h.getSlika()%>" class="form-control">
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="submit" class="btn btn-yinmn-blue">Sačuvaj izmene</button>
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
                    <td colspan="8" class="text-center">Nema jela za prikaz.</td>
                </tr>
                <% }%>
                </tbody>
            </table>
        </div>
    <script src="<%= request.getContextPath()%>/js/bootstrap.bundle.min.js"></script>
    </body>
</html>