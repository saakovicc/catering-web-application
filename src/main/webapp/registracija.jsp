<%-- 
    Document   : registracija
    Created on : 23. 6. 2025., 23:22:57
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<%@ include file="include/head.jsp" %>
<body>
<%@ include file="include/navbar.jsp" %>

<div class="container py-5">
    <h2 class="text-center mb-4">Registracija</h2>

    <form action="RegistracijaServlet" method="post" class="mx-auto" style="max-width: 700px;">
        <div class="row g-3">
            <div class="col-md-6">
                <label for="ime" class="form-label">Ime i prezime<span class="text-danger">*</span></label>
                <input type="text" class="form-control" id="ime" name="ime" placeholder="Unesite Vaše ime i prezime" required>
            </div>
            <div class="col-md-6">
                <label for="adresa" class="form-label">Adresa<span class="text-danger">*</span></label>
                <input type="text" class="form-control" id="adresa" name="adresa" placeholder="Unesite Vašu adresu" required>
            </div>
            <div class="col-md-6">
                <label for="email" class="form-label">Email<span class="text-danger">*</span></label>
                <input type="email" class="form-control" id="email" name="email" placeholder="email@example.com" required>
            </div>
            <div class="col-md-6">
                <label for="lozinka" class="form-label">Lozinka<span class="text-danger">*</span></label>
                <input type="password" class="form-control" id="lozinka" name="lozinka" placeholder="Unesite lozinku" required>
            </div>
            <div class="col-md-6">
                <label for="telefon" class="form-label">Telefon<span class="text-danger">*</span></label>
                <input type="tel" class="form-control" id="telefon" name="telefon" placeholder="+381 6x xxx xxx" required>
            </div>
        </div>

        <div class="text-end mt-4">
            <button type="submit" class="btn btn-yinmn-blue px-4">Registruj se</button>
        </div>
    </form>
</div>
</body>
</html>