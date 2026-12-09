<%@ Page Title="About" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="About.aspx.vb" Inherits="WebApplication1.About" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

    <!-- Page hero -->
    <section class="hero-gradient text-white py-5">
        <div class="container py-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-3">
                    <li class="breadcrumb-item"><a class="link-light" href="Default.aspx">Home</a></li>
                    <li class="breadcrumb-item active text-dm-cream" aria-current="page">About</li>
                </ol>
            </nav>
            <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">Empowering Minds, Inspiring Futures</span>
            <h1 class="display-4 fw-bold font-serif mb-2">About Datamex</h1>
            <p class="lead text-white-50 mb-0" style="max-width: 760px;">
                A community dedicated to nurturing a passion for learning and fostering academic
                excellence in every student.
            </p>
        </div>
    </section>

    <!-- Who we are -->
    <section class="py-5">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-7">
                    <span class="text-dm-maroon fw-semibold text-uppercase small">Who We Are</span>
                    <h2 class="display-6 fw-bold font-serif text-dm-green">Learning That Leads Somewhere</h2>
                    <p class="text-secondary">
                        Datamex College of Saint Adeline is dedicated to nurturing a passion for learning
                        and fostering academic excellence. We empower our students to achieve their full
                        potential and encourage every individual to thrive.
                    </p>
                    <p class="text-secondary">
                        We offer a wide range of academic programs designed to meet diverse interests and
                        career ambitions. Our experienced faculty deliver high-quality education and an
                        enriching, supportive learning experience that prepares students for success in an
                        increasingly competitive global environment.
                    </p>
                    <a href="Services.aspx" class="btn btn-dm-green px-4">See Our Programs</a>
                </div>
                <div class="col-lg-5">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h3 class="h5 fw-bold text-dm-green mb-3">Datamex at a Glance</h3>
                            <div class="row text-center g-3">
                                <div class="col-6">
                                    <div class="bg-dm-cream border rounded-3 p-3">
                                        <div class="display-6 fw-bold text-dm-maroon">4</div>
                                        <div class="small text-secondary">Branches</div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="bg-dm-cream border rounded-3 p-3">
                                        <div class="display-6 fw-bold text-dm-maroon">5</div>
                                        <div class="small text-secondary">College courses</div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="bg-dm-cream border rounded-3 p-3">
                                        <div class="display-6 fw-bold text-dm-maroon">6</div>
                                        <div class="small text-secondary">SHS tracks</div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="bg-dm-cream border rounded-3 p-3">
                                        <div class="display-6 fw-bold text-dm-maroon">2</div>
                                        <div class="small text-secondary">Divisions</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Mission / Vision / Values accordion (Bootstrap collapse animation) -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">What Drives Us</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Mission, Vision &amp; Values</h2>
                <p class="text-secondary mb-0">The principles behind everything we do.</p>
            </div>
            <div class="accordion mx-auto" id="aboutAccordion" style="max-width: 860px;">
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button" type="button" data-bs-toggle="collapse"
                            data-bs-target="#aboutMission" aria-expanded="true" aria-controls="aboutMission">
                            Our Mission
                        </button>
                    </h3>
                    <div id="aboutMission" class="accordion-collapse collapse show" data-bs-parent="#aboutAccordion">
                        <div class="accordion-body">
                            To help students grow by delivering accessible, high-quality and career-aligned
                            education that prepares them for the demands of a changing world.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#aboutVision" aria-expanded="false" aria-controls="aboutVision">
                            Our Vision
                        </button>
                    </h3>
                    <div id="aboutVision" class="accordion-collapse collapse" data-bs-parent="#aboutAccordion">
                        <div class="accordion-body">
                            To be a trusted institution known for empowering minds, inspiring futures and
                            developing graduates who are ready to lead in their chosen fields.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#aboutValues" aria-expanded="false" aria-controls="aboutValues">
                            Our Core Values
                        </button>
                    </h3>
                    <div id="aboutValues" class="accordion-collapse collapse" data-bs-parent="#aboutAccordion">
                        <div class="accordion-body">
                            Academic excellence, integrity, student-centred service and a genuine commitment
                            to the success of every learner.
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- What we stand for -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">The Datamex Difference</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">What We Stand For</h2>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-collection fs-2 text-dm-maroon d-block mb-3"></i>
                            <h3 class="h5 fw-bold">Diverse Programs</h3>
                            <p class="text-secondary mb-0">
                                A broad selection of college courses and senior high school tracks across
                                technology, business, tourism and hospitality.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-people fs-2 text-dm-maroon d-block mb-3"></i>
                            <h3 class="h5 fw-bold">Student-Centric Approach</h3>
                            <p class="text-secondary mb-0">
                                Supportive faculty and an enriching learning experience that puts the
                                student at the centre of everything.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-briefcase fs-2 text-dm-maroon d-block mb-3"></i>
                            <h3 class="h5 fw-bold">Career Readiness</h3>
                            <p class="text-secondary mb-0">
                                Graduates equipped with the knowledge, skills and confidence to excel in a
                                competitive global workplace.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to action -->
    <section class="bg-dm-green text-white py-5 text-center">
        <div class="container py-4">
            <h2 class="display-6 fw-bold font-serif">Be Part of the Datamex Community</h2>
            <p class="lead mb-4 text-white-50">
                Discover the program that fits your goals and take the next step with us.
            </p>
            <a href="Contact.aspx" class="btn btn-light text-dm-maroon btn-lg px-4 fw-semibold">Contact Us</a>
        </div>
    </section>

</asp:Content>
