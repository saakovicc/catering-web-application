<%-- 
    Document   : kontakt
    Created on : 18. 6. 2025., 21:06:01
    Author     : marij_x4mgzup
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <head>
        <meta charset="UTF-8">
        <title>Ketering Služba</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/kontakt.css">
    </head>
    <body>
        <%@ include file="include/navbar.jsp" %>

        <div class="container py-5">
            <h1 class="kontakt-naslov text-center mb-4">Kontaktirajte nas</h1>
            <p class="kontakt-opis text-center mb-5">
                Popunite formular i naš tim će vam se javiti u najkraćem roku sa ponudom prilagođenom vašem događaju.
            </p>

            <form action="KontaktServlet" method="post" class="row g-4" >
                <%
                    String poruke = (String) request.getAttribute("poruke");
                    if(poruke != null) {
                %>
                <h3><%= poruke%></h3>
                <% } %>
                <div class="col-md-6">
                    <label for="ime" class="form-label kontakt-label">Ime i prezime <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="ime" name="ime" placeholder="Vaše ime i prezime" required>
                </div>
                <div class="col-md-6">
                    <label for="email" class="form-label kontakt-label">Email adresa <span class="text-danger">*</span></label>
                    <input type="email" class="form-control" id="email" name="email" placeholder="email@example.com" required>
                </div>
                <div class="col-md-6">
                    <label for="telefon" class="form-label kontakt-label">Telefon</label>
                    <input type="tel" class="form-control" id="telefon" name="telefon" placeholder="+381 6x xxx xxx">
                </div>
                <div class="col-md-6">
                    <label for="datum" class="form-label kontakt-label">Datum događaja<span class="text-danger">*</span></label>
                    <input type="date" class="form-control" id="datum" name="datum">
                </div>
                <div class="col-md-6">
                    <label for="tip" class="form-label kontakt-label">Tip događaja<span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="tip" name="tip" placeholder="Napišite nam tip Vašeg događaja" required>
                </div>
                <div class="col-md-6">
                    <label for="broj" class="form-label kontakt-label">Broj osoba<span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="broj" name="broj"placeholder="Napišite broj osoba" required>
                </div>
                <div class="col-12">
                    <label for="poruka" class="form-label kontakt-label">Poruka</label>
                    <textarea class="form-control" id="poruka" name="poruka" rows="5" placeholder="Recite nam nešto više o vašem događaju..."></textarea>
                </div>
                <div class="col-12 text-end">
                    <button type="submit" class="btn btn-yinmn-blue px-4 py-2">Pošalji upit</button>
                </div>
            </form>

            <hr class="my-5">

            <div class="kontakt-info-box row text-center text-white">
                <div class="col-md-4 mb-3">
                    <h5>Kontakt telefon</h5>
                    <p>+381 69 000 000</p>
                </div>
                <div class="col-md-4 mb-3">
                    <h5>Email adresa</h5>
                    <p>kontakt@ketering.rs</p>
                </div>
                <div class="col-md-4 mb-3">
                    <h5>Adresa</h5>
                    <p>Nemanjina, Beograd 11000, Srbija</p>
                </div>
            </div>
        </div>

        <%@ include file="include/footer.jsp" %>
    </body>
</html>