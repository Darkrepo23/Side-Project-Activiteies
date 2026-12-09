<%@ Page Title="Home" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="Default.aspx.vb" Inherits="WebApplication1._Default" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

    <!-- Hero carousel (Bootstrap fade animation) -->
    <div id="heroCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="6500">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
        </div>
        <div class="carousel-inner">

            <!-- Slide 1 -->
            <div class="carousel-item active">
                <section class="hero-gradient text-white">
                    <div class="container py-5">
                        <div class="row align-items-center g-5 py-4">
                            <div class="col-lg-7">
                                <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">S.Y. 2026&ndash;2027 Admissions Open</span>
                                <h1 class="display-4 fw-bold font-serif">Your Path to Success Starts Here</h1>
                                <p class="lead text-white-50 mb-4">
                                    Datamex College of Saint Adeline offers college degrees and senior high school
                                    tracks designed for the careers of tomorrow.
                                </p>
                                <div class="d-flex flex-wrap gap-2">
                                    <a href="Contact.aspx" class="btn btn-light text-dm-maroon btn-lg px-4 fw-semibold">Apply Today</a>
                                    <a href="Services.aspx" class="btn btn-outline-light btn-lg px-4">Explore Programs</a>
                                </div>
                            </div>
                            <div class="col-lg-5 d-none d-lg-block">
                                <div class="card border-0 shadow-lg text-dark">
                                    <div class="card-body p-4">
                                        <h2 class="h5 fw-bold text-dm-green mb-3">Datamex at a Glance</h2>
                                        <ul class="list-unstyled mb-0">
                                            <li class="d-flex gap-3 mb-3">
                                                <i class="bi bi-geo-alt-fill fs-4 text-dm-maroon"></i>
                                                <span><strong class="d-block">4 branches</strong><span class="text-secondary small">Fairview, Valenzuela, Caloocan, Meycauayan</span></span>
                                            </li>
                                            <li class="d-flex gap-3 mb-3">
                                                <i class="bi bi-mortarboard-fill fs-4 text-dm-maroon"></i>
                                                <span><strong class="d-block">College &amp; Senior High</strong><span class="text-secondary small">Programs aligned with your goals</span></span>
                                            </li>
                                            <li class="d-flex gap-3">
                                                <i class="bi bi-briefcase-fill fs-4 text-dm-maroon"></i>
                                                <span><strong class="d-block">Career-ready</strong><span class="text-secondary small">Skills that employers look for</span></span>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>

            <!-- Slide 2 -->
            <div class="carousel-item">
                <section class="hero-gradient text-white">
                    <div class="container py-5">
                        <div class="row align-items-center g-5 py-4">
                            <div class="col-lg-7">
                                <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">Empowering Minds, Inspiring Futures</span>
                                <h2 class="display-4 fw-bold font-serif">A Community That Helps You Thrive</h2>
                                <p class="lead text-white-50 mb-4">
                                    Our experienced faculty deliver high-quality education and an enriching,
                                    supportive learning experience for every student.
                                </p>
                                <div class="d-flex flex-wrap gap-2">
                                    <a href="About.aspx" class="btn btn-light text-dm-maroon btn-lg px-4 fw-semibold">About Datamex</a>
                                    <a href="Contact.aspx" class="btn btn-outline-light btn-lg px-4">Contact Us</a>
                                </div>
                            </div>
                            <div class="col-lg-5 d-none d-lg-block">
                                <div class="card border-0 shadow-lg text-dark">
                                    <div class="card-body p-4">
                                        <h2 class="h5 fw-bold text-dm-green mb-3">Why Students Choose Us</h2>
                                        <ol class="list-unstyled mb-0">
                                            <li class="d-flex gap-3 mb-3">
                                                <span class="step-number">01</span>
                                                <span><strong class="d-block">Diverse Programs</strong><span class="text-secondary small">College courses and SHS tracks under one roof</span></span>
                                            </li>
                                            <li class="d-flex gap-3 mb-3">
                                                <span class="step-number">02</span>
                                                <span><strong class="d-block">Student-Centric Approach</strong><span class="text-secondary small">Support that puts learners first</span></span>
                                            </li>
                                            <li class="d-flex gap-3">
                                                <span class="step-number">03</span>
                                                <span><strong class="d-block">Career Readiness</strong><span class="text-secondary small">Prepared for the competitive global workplace</span></span>
                                            </li>
                                        </ol>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>

            <!-- Slide 3 -->
            <div class="carousel-item">
                <section class="hero-gradient text-white">
                    <div class="container py-5">
                        <div class="row align-items-center g-5 py-4">
                            <div class="col-lg-7">
                                <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">Career Readiness</span>
                                <h2 class="display-4 fw-bold font-serif">Graduate Ready for the Real World</h2>
                                <p class="lead text-white-50 mb-4">
                                    Hands-on learning, industry-aligned programs and support that follows you
                                    beyond the classroom.
                                </p>
                                <div class="d-flex flex-wrap gap-2">
                                    <a href="Services.aspx" class="btn btn-light text-dm-maroon btn-lg px-4 fw-semibold">Browse Programs</a>
                                    <a href="Contact.aspx" class="btn btn-outline-light btn-lg px-4">Talk to Admissions</a>
                                </div>
                            </div>
                            <div class="col-lg-5 d-none d-lg-block">
                                <div class="card border-0 shadow-lg text-dark">
                                    <div class="card-body p-4">
                                        <h2 class="h5 fw-bold text-dm-green mb-3">How to Enrol</h2>
                                        <ol class="list-group list-group-numbered list-group-flush">
                                            <li class="list-group-item px-0">Choose your program or SHS track.</li>
                                            <li class="list-group-item px-0">Prepare your requirements.</li>
                                            <li class="list-group-item px-0 border-0">Visit your preferred branch and enrol.</li>
                                        </ol>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
        </div>

        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>

    <!-- Why Datamex -->
    <section class="py-5" id="why">
        <div class="container">
            <div class="text-center mb-5">
                <span class="text-dm-maroon fw-semibold text-uppercase small">Why Datamex</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Why Datamex College of St. Adeline?</h2>
                <p class="text-secondary mb-0 mx-auto" style="max-width: 720px;">
                    We offer a wide range of academic programs designed to meet diverse interests and
                    career ambitions, backed by faculty who care about your success.
                </p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <div class="step-number mb-2">01</div>
                            <h3 class="h5 card-title fw-bold">Diverse Programs</h3>
                            <p class="card-text text-secondary mb-0">
                                College courses and senior high school tracks that cover technology,
                                business, tourism, hospitality and the arts.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <div class="step-number mb-2">02</div>
                            <h3 class="h5 card-title fw-bold">Student-Centric Approach</h3>
                            <p class="card-text text-secondary mb-0">
                                An enriching and supportive learning experience that encourages every
                                student to reach their full potential.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <div class="step-number mb-2">03</div>
                            <h3 class="h5 card-title fw-bold">Career Readiness</h3>
                            <p class="card-text text-secondary mb-0">
                                We prepare graduates for success in an increasingly competitive global
                                environment with skills that matter.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Empowering minds -->
    <section class="py-5">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6">
                    <span class="text-dm-maroon fw-semibold text-uppercase small">Our Promise</span>
                    <h2 class="display-6 fw-bold font-serif text-dm-green">Empowering Minds,<br />Inspiring Futures.</h2>
                    <p class="text-secondary">
                        At Datamex College of Saint Adeline, we are dedicated to nurturing a passion for
                        learning and fostering academic excellence. We empower our students to achieve
                        their full potential.
                    </p>
                    <p class="text-secondary">
                        Join us on a journey of knowledge and growth, where every individual is encouraged
                        to thrive. Explore a world of endless possibilities with Datamex College of Saint Adeline.
                    </p>
                    <a href="About.aspx" class="btn btn-dm-green px-4">Explore More</a>
                </div>
                <div class="col-lg-6">
                    <div class="bg-dm-green text-white rounded-4 p-5 shadow">
                        <i class="bi bi-mortarboard-fill display-4 text-dm-cream"></i>
                        <p class="fs-4 fw-semibold font-serif mt-3 mb-2">Your path to success starts here.</p>
                        <p class="text-white-50 mb-4">
                            Whether you are entering college or senior high school, our programs are built
                            around where you want to go next.
                        </p>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="Services.aspx" class="btn btn-light text-dm-green fw-semibold">View Programs</a>
                            <a href="Contact.aspx" class="btn btn-outline-light">Apply Now</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured programs -->
    <section class="py-5">
        <div class="container">
            <div class="d-flex flex-column flex-md-row align-items-md-end justify-content-between gap-3 mb-4">
                <div>
                    <span class="text-dm-maroon fw-semibold text-uppercase small">Programs</span>
                    <h2 class="display-6 fw-bold font-serif text-dm-green mb-0">Find Your Field</h2>
                </div>
                <a href="Services.aspx" class="btn btn-outline-dm-green">View All Programs</a>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-laptop fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Information Technology</h3>
                            <p class="card-text text-secondary">
                                Programming, networks, cybersecurity and databases for the digital workplace.
                            </p>
                            <a href="Services.aspx" class="link-dm-green fw-semibold">Learn More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-airplane fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Tourism Management</h3>
                            <p class="card-text text-secondary">
                                Sustainable tourism, destination management and hands-on industry experience.
                            </p>
                            <a href="Services.aspx" class="link-dm-green fw-semibold">Learn More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-briefcase fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Office Administration</h3>
                            <p class="card-text text-secondary">
                                Management, organisation and technology skills for today's business environment.
                            </p>
                            <a href="Services.aspx" class="link-dm-green fw-semibold">Learn More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Branches -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">Where to Find Us</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Four Branches, One Standard</h2>
                <p class="text-secondary mb-0">Choose the branch nearest you and visit us for enrolment inquiries.</p>
            </div>
            <div class="row g-4">
                <div class="col-sm-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center">
                        <div class="card-body p-4">
                            <i class="bi bi-geo-alt-fill fs-2 text-dm-maroon"></i>
                            <h3 class="h5 fw-bold mt-2">Fairview</h3>
                            <p class="small text-secondary mb-1">85 Commonwealth Ave, Quezon City</p>
                            <p class="small mb-0"><i class="bi bi-telephone-fill text-dm-green"></i> 8921-8350</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center">
                        <div class="card-body p-4">
                            <i class="bi bi-geo-alt-fill fs-2 text-dm-maroon"></i>
                            <h3 class="h5 fw-bold mt-2">Valenzuela</h3>
                            <p class="small text-secondary mb-1">Gotaco Bldg 2, MacArthur Highway</p>
                            <p class="small mb-0"><i class="bi bi-telephone-fill text-dm-green"></i> 8292-7536</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center">
                        <div class="card-body p-4">
                            <i class="bi bi-geo-alt-fill fs-2 text-dm-maroon"></i>
                            <h3 class="h5 fw-bold mt-2">Caloocan</h3>
                            <p class="small text-secondary mb-1">357 J. Teodoro St, cor 10th Ave</p>
                            <p class="small mb-0"><i class="bi bi-telephone-fill text-dm-green"></i> 8366-1970</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center">
                        <div class="card-body p-4">
                            <i class="bi bi-geo-alt-fill fs-2 text-dm-maroon"></i>
                            <h3 class="h5 fw-bold mt-2">Meycauayan</h3>
                            <p class="small text-secondary mb-1">85 Requino St, Saluysoy, Bulacan</p>
                            <p class="small mb-0"><i class="bi bi-phone-fill text-dm-green"></i> (0951) 296-5086</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Admissions accordion (Bootstrap collapse animation) -->
    <section class="py-5">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-4">
                    <span class="text-dm-maroon fw-semibold text-uppercase small">Admissions</span>
                    <h2 class="display-6 fw-bold font-serif text-dm-green">Questions? We Have Answers.</h2>
                    <p class="text-secondary">Everything you need to know before you apply.</p>
                    <a href="Contact.aspx" class="btn btn-dm-green">Contact Admissions</a>
                </div>
                <div class="col-lg-8">
                    <div class="accordion" id="homeFaq">
                        <div class="accordion-item">
                            <h3 class="accordion-header">
                                <button class="accordion-button" type="button" data-bs-toggle="collapse"
                                    data-bs-target="#faqOne" aria-expanded="true" aria-controls="faqOne">
                                    What programs does Datamex offer?
                                </button>
                            </h3>
                            <div id="faqOne" class="accordion-collapse collapse show" data-bs-parent="#homeFaq">
                                <div class="accordion-body">
                                    We offer college courses in Information Technology, Office Administration,
                                    Tourism Management, Hotel Management and Associate in Computer Technology,
                                    plus senior high school tracks such as STEM, ABM, HUMSS, GAS, HE and ICT.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h3 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                                    data-bs-target="#faqTwo" aria-expanded="false" aria-controls="faqTwo">
                                    How do I enrol?
                                </button>
                            </h3>
                            <div id="faqTwo" class="accordion-collapse collapse" data-bs-parent="#homeFaq">
                                <div class="accordion-body">
                                    Choose your program, prepare your requirements, then visit your preferred
                                    branch. You can also message us through our Facebook page or call us for
                                    guidance.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h3 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                                    data-bs-target="#faqThree" aria-expanded="false" aria-controls="faqThree">
                                    Do you accept senior high school students?
                                </button>
                            </h3>
                            <div id="faqThree" class="accordion-collapse collapse" data-bs-parent="#homeFaq">
                                <div class="accordion-body">
                                    Yes. Our senior high school tracks are aligned with government standards
                                    and prepare students for college and career paths.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to action -->
    <section class="bg-dm-maroon text-white py-5 text-center">
        <div class="container py-4">
            <h2 class="display-6 fw-bold font-serif">Are you ready to embark on your academic journey?</h2>
            <p class="lead mb-4 text-white-50">
                Your future starts here, and we are eager to assist you every step of the way.
            </p>
            <a href="Contact.aspx" class="btn btn-light btn-lg px-4 text-dm-maroon fw-semibold">Apply Now</a>
        </div>
    </section>

</asp:Content>
