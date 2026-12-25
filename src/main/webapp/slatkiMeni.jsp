<%-- 
    Document   : slatkiMeni
    Created on : 18. 6. 2025., 20:33:19
    Author     : marij_x4mgzup
--%>

<%@page import="Models.HibernateUtil"%>
<%@page import="java.util.List"%>
<%@page import="Models.hrana"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <body>
        <%@ include file="include/navbar.jsp" %>
        <h1 class="display-4 hero-title">Ponuda svih naših slatkih jela</h1>
        <div class="container text-center">
            <%
                org.hibernate.Session hibSession = null;
                List<hrana> artikli = null;

                try {
                    hibSession = HibernateUtil.getSessionFactory().openSession();
                    artikli = hibSession.createQuery("from hrana where Kategorija = :Kategorija", hrana.class)
                            .setParameter("Kategorija", "slatko")
                            .list();

                    int counter = 0;
                    for (hrana artikal : artikli) {
                        if (counter % 3 == 0) {
            %>
            <div class="row py-4 px-3">
                <%
                    }
                %>
                <div class="col">
                    <div class="card" style="width: 18rem;">
                        <img src="<%= artikal.getSlika()%>" class="card-img-top" alt="slika">
                        <div class="card-body">
                            <h5 class="card-title"><%= artikal.getNaziv()%></h5>
                            <p class="card-text"><%= artikal.getOpis()%></p>
                            <button type="button" class="btn btn-yinmn-blue" data-bs-toggle="modal" data-bs-target="#modal-<%= artikal.getID()%>">Saznaj više</button>
                        </div>
                    </div>
                </div>
                <%
                    counter++;
                    if (counter % 3 == 0) {
                %>
            </div>
            <% } %>
            
                <div class="modal fade" id="modal-<%= artikal.getID()%>" tabindex="-1" aria-labelledby="modalLabel-<%= artikal.getID()%>" aria-hidden="true">
                    <div class="modal-dialog">
                         <form action="DodajUKorpu" method="post">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title" id="modalLabel-<%= artikal.getID()%>"><%= artikal.getNaziv()%></h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Zatvori"></button>
                            </div>
                            <div class="modal-body">
                                <p><%= artikal.getOpis()%></p>
                                <p>Cena: <%= artikal.getCena()%></p> <br>
                                Količina <input type="number"  name="kolicina" min="1" max="10">
                                <input type="hidden" name="ID" value="<%= artikal.getID() %>" />
                            </div>
                            <div class="modal-footer">
                                <button type="submit" class="btn btn-yinmn-blue">Poruči</button>
                                <button type="button" class="btn" data-bs-dismiss="modal">Zatvori</button>
                            </div>
                        </div>
                         </form>
                    </div>
                </div>

            <%
                }
                if (counter % 3 != 0) {
            %>
        </div>
        <%
                }
            } catch (Exception e) {
                out.println("Greška: " + e.getMessage());
            } finally {
                if (hibSession != null) {
                    hibSession.close();
                }
            }
        %>
        <%@ include file="include/footer.jsp" %>
    </body>
</html>