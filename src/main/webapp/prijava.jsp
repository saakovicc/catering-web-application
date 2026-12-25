<%-- 
    Document   : prijava
    Created on : 23. 6. 2025., 23:05:42
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <body>
        <%@ include file="include/navbar.jsp" %>

        <div class="container py-5">
            <h2 class="text-center mb-4">Prijava</h2>

            <form action="PrijavaServlet" method="post" class="mx-auto" style="max-width: 500px;">
                <div class="mb-3">
                    <label for="email" class="form-label">Email<span class="text-danger">*</span></label>
                    <input type="email" class="form-control" id="email" name="email" placeholder="email@example.com" required>
                </div>
                <div class="mb-3">
                    <label for="lozinka" class="form-label">Lozinka<span class="text-danger">*</span></label>
                    <input type="password" class="form-control" id="lozinka" name="lozinka" placeholder="Unesite Vašu lozinku" required>
                </div>
                <div class="text-center mt-4">
                    <p class="mb-3">
                        Nemate nalog? <a href="registracija.jsp">Registrujte se</a>
                    </p>
                    <button type="submit" class="btn btn-yinmn-blue">Prijavi se</button>
                </div>
            </form>
        </div>
    </body>
</html>