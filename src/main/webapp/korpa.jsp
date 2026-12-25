<%-- 
    Document   : korpa
    Created on : 25. 6. 2025., 15:20:47
    Author     : marij_x4mgzup
--%>

<%@page import="Models.hrana"%>
<%@page import="Models.HibernateUtil"%>
<%@page import="Models.Korpa"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <body>
        <%@ include file="include/navbar.jsp" %>
        <%
            korisnik ulogovan = (korisnik) session.getAttribute("ulogovan");
            List<Korpa> korpa = (List<Korpa>) session.getAttribute("korpa");
            if (korpa != null && !korpa.isEmpty()) {
                org.hibernate.Session hibSession = HibernateUtil.getSessionFactory().openSession();
                double ukupno = 0;
        %>
        <div class="container py-5">
            <h2 class="text-center mb-4">Vaša korpa</h2>

            <div class="row g-4">
                <%
                    for (Korpa k : korpa) {
                        hrana proizvod = hibSession.get(hrana.class, k.getID());
                        double ukupnaCena = 0;
                        if (ulogovan != null) {
                            if (ulogovan.getBodovi() == 300) {
                                ukupnaCena = proizvod.getCena() * k.getKolicina() * 0.9;
                                ukupno += ukupnaCena;
                            } else {
                                ukupnaCena = proizvod.getCena() * k.getKolicina();
                                ukupno += ukupnaCena;
                            }
                        } else {
                            ukupnaCena = proizvod.getCena() * k.getKolicina();
                            ukupno += ukupnaCena;
                        }
                %>
                <div class="col-md-6">
                    <div class="card korpa-kartica h-100 shadow-sm">
                        <div class="row g-0">
                            <div class="col-md-4">
                                <img src="<%=proizvod.getSlika()%>" class="img-fluid rounded-start" alt="slika jela">
                            </div>
                            <div class="col-md-8">
                                <div class="card-body">
                                    <h5 class="card-title"><%=proizvod.getNaziv()%></h5>
                                    <p class="card-text">Cena: <%=proizvod.getCena()%>RSD</p>
                                    <p class="card-text">Količina: <%=k.getKolicina()%></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <% } hibSession.close();%>
            </div>
            <% if(ulogovan!=null) {%>
            <form action="ZavrsiPorudzbinuUlogovani" method="post">
               <div class="text-end mt-5">
                <h4 class="fw-bold">Ukupan iznos: <%=ukupno%> RSD</h4>
                <button type="submit" class="btn btn-yinmn-blue px-4 py-2 mt-3">Završi porudžbinu</button>
            </div> 
            </form>
            
            <% }else{ %>
            <div class="text-end mt-5">
                <h4 class="fw-bold">Ukupan iznos: <%=ukupno%> RSD</h4>
                <a href="unos.jsp" class="btn btn-yinmn-blue px-4 py-2 mt-3">Završi porudžbinu</a>
            </div>
            <%}%>
        </div>
        <%} else { %>
        <div class="container py-5">
            <h2 class="text-center mb-4">Vaša korpa je prazna!</h2>
        </div>
        <%}%>
    </body>
</html>