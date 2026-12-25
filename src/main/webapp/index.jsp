<%-- 
    Document   : index
    Created on : 17. 6. 2025., 15:45:23
    Author     : marij_x4mgzup
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
    <%@ include file="include/head.jsp" %>
    <body>
        <%@ include file="include/navbar.jsp" %>

        <div class="hero-section">
            <div class="overlay">
                <div class="hero-content text-light d-flex flex-column justify-content-center align-items-center text-center">
                    <h1 class="display-4 hero-title">Dobrodošli u ketering službu</h1>
                    <p class="lead px-3">
                        Bilo da planirate intimno porodično okupljanje, poslovni ručak ili veliku proslavu, naša ketering služba je tu da obogati svaki događaj sveže pripremljenim jelima i profesionalnom uslugom. Verujemo da je ukusna hrana srce svakog uspešnog događaja, zato biramo samo najkvalitetnije sastojke i pažljivo osmišljavamo svaki meni prema vašim željama. Prepustite organizaciju nama i uživajte u vrhunskom ukusu i neodoljivoj prezentaciji svakog jela.
                    </p>
                    <div class="d-flex gap-3 mt-3 flex-wrap justify-content-center">
                        <a href="slatkiMeni.jsp" class="btn btn-yinmn-blue">Pogledaj ponudu slatkih jela</a>
                        <a href="slaniMeni.jsp" class="btn btn-yinmn-blue">Pogledaj ponudu slanih jela</a>
                    </div>
                </div>
            </div>
        </div>


        <div class="container my-5">
            <h2 class="mb-4">Zašto izabrati naš ketering?</h2>
            <div class="row text-start">
                <div class="col">
                    <h5>✔️ Sveže pripremljeno</h5>
                    <p>Koristimo samo najkvalitetnije sastojke i svaki obrok pripremamo neposredno pre dostave.</p>
                </div>
                <div class="col">
                    <h5>✔️ Prilagodljivo svakom događaju</h5>
                    <p>Bilo da je rođendan, svadba, poslovni ručak – imamo rešenje za vas.</p>
                </div>
                <div class="col">
                    <h5>✔️ Profesionalna usluga</h5>
                    <p>Naš tim vodi računa o svakom detalju – od prezentacije do dostave.</p>
                </div>
            </div>
        </div>

        <div class="container my-5">
            <div class="row text-center mb-5">
                <h3>Izdvajamo iz ponude</h3>
                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm">
                        <img src="images/sendvici.jpeg" class="card-img-top" alt="Mini sendviči">
                        <div class="card-body">
                            <h5 class="card-title">Mini sendviči</h5>
                            <p class="card-text">Mali, ali bogati ukusom – idealni za koktele, sastanke i proslave.</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm">
                        <img src="images/cheesecake.jpeg" class="card-img-top" alt="Korpice sa voćem">
                        <div class="card-body">
                            <h5 class="card-title">Mini cheesecake zalogaji</h5>
                            <p class="card-text">Hladni, kremasti kolačići sa ukusom vanile i maline, idealni za svečane prilike.</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm">
                        <img src="images/rolnice.jpeg" class="card-img-top" alt="Rolnice sa sirom">
                        <div class="card-body">
                            <h5 class="card-title">Rolnice sa sirom</h5>
                            <p class="card-text">Hrskave rolnice punjene krem sirom i aromatičnim začinima – toplo predjelo koje svi vole.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container-fluid py-5" style="background-color: var(--beaver-3); color: white;">
            <div class="container">
                <h2 class="text-center mb-4">Često postavljana pitanja</h2>
                <div class="accordion" id="faqAccordion">

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading1">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq1" aria-expanded="false" aria-controls="faq1">
                                Da li vršite dostavu vikendom?
                            </button>
                        </h2>
                        <div id="faq1" class="accordion-collapse collapse" aria-labelledby="heading1" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Da, radimo sve dane u nedelji uz prethodnu najavu.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading2">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2" aria-expanded="false" aria-controls="faq2">
                                Koliko ranije treba da se poruči ketering?
                            </button>
                        </h2>
                        <div id="faq2" class="accordion-collapse collapse" aria-labelledby="heading2" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Idealno je da porudžbinu napravite minimum 48 sati unapred, kako bismo mogli sve da pripremimo na vreme.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading3">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3" aria-expanded="false" aria-controls="faq3">
                                Da li dostavljate van Beograda?
                            </button>
                        </h2>
                        <div id="faq3" class="accordion-collapse collapse" aria-labelledby="heading3" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Dostava je moguća i van Beograda uz prethodni dogovor. Kontaktirajte nas za detalje i troškove dostave.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading4">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4" aria-expanded="false" aria-controls="faq4">
                                Koji je minimalan broj osoba za porudžbinu?
                            </button>
                        </h2>
                        <div id="faq4" class="accordion-collapse collapse" aria-labelledby="heading4" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Minimalna porudžbina je za 10 osoba. Za manje događaje takođe možemo napraviti posebne ponude.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading5">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq5" aria-expanded="false" aria-controls="faq5">
                                Da li radite i ketering za rođendane i venčanja?
                            </button>
                        </h2>
                        <div id="faq5" class="accordion-collapse collapse" aria-labelledby="heading5" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Naravno! Naš tim se specijalizovao za sve vrste događaja – od korporativnih proslava do intimnih okupljanja.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading6">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq6" aria-expanded="false" aria-controls="faq6">
                                Da li je moguće prilagoditi jelovnik posebnim zahtevima?
                            </button>
                        </h2>
                        <div id="faq6" class="accordion-collapse collapse" aria-labelledby="heading6" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Da, rado ćemo prilagoditi jelovnik posebnim dijetetskim i alergijskim zahtevima.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item" style="background-color: var(--beaver-2); color: white;">
                        <h2 class="accordion-header" id="heading7">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq7" aria-expanded="false" aria-controls="faq7">
                                Kako mogu da vas kontaktiram?
                            </button>
                        </h2>
                        <div id="faq7" class="accordion-collapse collapse" aria-labelledby="heading7" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Možete nas pozvati, poslati e-mail ili nas pronaći na društvenim mrežama. Odgovaramo u roku od nekoliko sati.
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>


        <div class="container-fluid bg-raw-umber text-white py-4 mt-5 text-center">
            <h4>Organizujete događaj? Prepustite ketering nama!</h4>
            <a href="kontakt.jsp" class="btn btn-light mt-2">Zatraži ponudu</a>
        </div>

        <%@ include file="include/footer.jsp" %>
    </body>
</html>