<%@ Page Title="Programs" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="Services.aspx.vb" Inherits="WebApplication1.Services" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

    <!-- Page hero -->
    <section class="hero-gradient text-white py-5">
        <div class="container py-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-3">
                    <li class="breadcrumb-item"><a class="link-light" href="Default.aspx">Home</a></li>
                    <li class="breadcrumb-item active text-dm-cream" aria-current="page">Programs</li>
                </ol>
            </nav>
            <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">College &amp; Senior High</span>
            <h1 class="display-4 fw-bold font-serif mb-2">Our Programs</h1>
            <p class="lead text-white-50 mb-0" style="max-width: 760px;">
                Explore the college courses and senior high school tracks offered by Datamex College
                of Saint Adeline.
            </p>
        </div>
    </section>

    <!-- College courses -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">College Courses</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Build Your Career Foundation</h2>
                <p class="text-secondary mb-0 mx-auto" style="max-width: 760px;">
                    Programs designed to prepare students for career advancement in their chosen fields.
                    Select a course to learn more.
                </p>
            </div>
            <div class="row g-4">
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-laptop fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Information Technology</h3>
                            <p class="card-text text-secondary">
                                Programming, network administration, cybersecurity and database management.
                            </p>
                            <button type="button" class="btn btn-outline-dm-green" data-bs-toggle="modal" data-bs-target="#itModal">
                                Learn More
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-briefcase fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Office Administration</h3>
                            <p class="card-text text-secondary">
                                Management, organisation and technology for today's business environment.
                            </p>
                            <button type="button" class="btn btn-outline-dm-green" data-bs-toggle="modal" data-bs-target="#oaModal">
                                Learn More
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-airplane fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Tourism Management</h3>
                            <p class="card-text text-secondary">
                                Sustainable tourism, destination management and hands-on industry experience.
                            </p>
                            <button type="button" class="btn btn-outline-dm-green" data-bs-toggle="modal" data-bs-target="#tourismModal">
                                Learn More
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-building fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">BS Hotel Management</h3>
                            <p class="card-text text-secondary">
                                Hotel operations, guest service and food and beverage management.
                            </p>
                            <button type="button" class="btn btn-outline-dm-green" data-bs-toggle="modal" data-bs-target="#hotelModal">
                                Learn More
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <i class="bi bi-pc-display fs-1 text-dm-green d-block mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">Associate in Computer Technology</h3>
                            <p class="card-text text-secondary">
                                Essential skills in computer systems, programming and networking.
                            </p>
                            <button type="button" class="btn btn-outline-dm-green" data-bs-toggle="modal" data-bs-target="#actModal">
                                Learn More
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="card h-100 border-0 text-white bg-dm-green">
                        <div class="card-body p-4 d-flex flex-column">
                            <i class="bi bi-mortarboard fs-1 text-dm-cream mb-3" aria-hidden="true"></i>
                            <h3 class="h5 card-title fw-bold">Not sure which program?</h3>
                            <p class="text-white-50">
                                Talk to our admissions team and we will help you choose the right path.
                            </p>
                            <a href="Contact.aspx" class="btn btn-light text-dm-green fw-semibold mt-auto">Ask Admissions</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Senior high tracks accordion (Bootstrap collapse animation) -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">Senior High School</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Senior High Tracks</h2>
                <p class="text-secondary mb-0">Aligned with government standards and built for your next step.</p>
            </div>
            <div class="accordion mx-auto" id="shsAccordion" style="max-width: 880px;">
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsAbm" aria-expanded="true" aria-controls="shsAbm">
                            <i class="bi bi-calculator me-2 text-dm-maroon"></i> Accountancy, Business &amp; Management (ABM)
                        </button>
                    </h3>
                    <div id="shsAbm" class="accordion-collapse collapse show" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            Foundational skills in accounting, marketing and management for careers in
                            business, finance and entrepreneurship.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsStem" aria-expanded="false" aria-controls="shsStem">
                            <i class="bi bi-gear me-2 text-dm-maroon"></i> Science, Technology, Engineering &amp; Mathematics (STEM)
                        </button>
                    </h3>
                    <div id="shsStem" class="accordion-collapse collapse" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            For students with a strong interest in scientific inquiry, engineering and
                            mathematics, preparing them for advanced study and technical careers.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsGas" aria-expanded="false" aria-controls="shsGas">
                            <i class="bi bi-journal-text me-2 text-dm-maroon"></i> General Academics Strand (GAS)
                        </button>
                    </h3>
                    <div id="shsGas" class="accordion-collapse collapse" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            A flexible curriculum for students still exploring their options, with a broad
                            foundation across different fields of study.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsHe" aria-expanded="false" aria-controls="shsHe">
                            <i class="bi bi-house-heart me-2 text-dm-maroon"></i> Home Economics (HE)
                        </button>
                    </h3>
                    <div id="shsHe" class="accordion-collapse collapse" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            Practical life and professional skills in hospitality, nutrition and household
                            management.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsHumss" aria-expanded="false" aria-controls="shsHumss">
                            <i class="bi bi-book me-2 text-dm-maroon"></i> Humanities &amp; Social Sciences (HUMSS)
                        </button>
                    </h3>
                    <div id="shsHumss" class="accordion-collapse collapse" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            Social studies, literature and the arts, building critical thinking and
                            communication skills for education, social work and creative industries.
                        </div>
                    </div>
                </div>
                <div class="accordion-item">
                    <h3 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#shsIct" aria-expanded="false" aria-controls="shsIct">
                            <i class="bi bi-code-slash me-2 text-dm-maroon"></i> Information Communication &amp; Technology (ICT)
                        </button>
                    </h3>
                    <div id="shsIct" class="accordion-collapse collapse" data-bs-parent="#shsAccordion">
                        <div class="accordion-body">
                            Digital literacy and applied technology for careers in IT, digital
                            communications and multimedia.
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to action -->
    <section class="bg-dm-maroon text-white py-5 text-center">
        <div class="container py-4">
            <h2 class="display-6 fw-bold font-serif">Ready to Get Started?</h2>
            <p class="lead mb-4 text-white-50">
                Get in touch with us today and let us help you choose the right program.
            </p>
            <a href="Contact.aspx" class="btn btn-light btn-lg px-4 text-dm-maroon fw-semibold">Apply Now</a>
        </div>
    </section>

    <!-- Course modals (Bootstrap fade animation) -->
    <div class="modal fade" id="itModal" tabindex="-1" aria-labelledby="itModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5" id="itModalLabel">BS Information Technology</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>
                        A comprehensive education in the design, implementation and management of
                        information systems. Students learn programming, network administration,
                        cybersecurity and database management, and gain a deep understanding of
                        emerging technologies.
                    </p>
                    <h3 class="h6 text-dm-green">Career Opportunities</h3>
                    <p class="mb-0 text-secondary">
                        Computer Programmer, Cybersecurity Manager, IT Technician, Web Developer,
                        Network Engineer, Software Developer, Software Engineer
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="Contact.aspx" class="btn btn-dm-maroon">Apply Now</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="oaModal" tabindex="-1" aria-labelledby="oaModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5" id="oaModalLabel">BS Office Administration</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>
                        Essential skills for success in today's business environment, focusing on
                        management, organisation and technology in office settings. Students gain
                        hands-on experience in human resources, project management and financial
                        administration.
                    </p>
                    <h3 class="h6 text-dm-green">Career Opportunities</h3>
                    <p class="mb-0 text-secondary">
                        Office Manager, Administrative Assistant, Customer Relations Officer,
                        Office Supervisor, Executive Secretary, Front Office Executive
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="Contact.aspx" class="btn btn-dm-maroon">Apply Now</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="tourismModal" tabindex="-1" aria-labelledby="tourismModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5" id="tourismModalLabel">BS Tourism Management</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>
                        An engaging program that prepares students for diverse roles in the tourism and
                        hospitality sectors. It covers sustainable tourism, marketing strategies and
                        destination management, with hands-on experience through internships.
                    </p>
                    <h3 class="h6 text-dm-green">Career Opportunities</h3>
                    <p class="mb-0 text-secondary">
                        Travel Agent, Tour Consultant, Hotel Manager, Event Planner, Destination
                        Marketing Specialist, Cruise Director, Resort Manager
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="Contact.aspx" class="btn btn-dm-maroon">Apply Now</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="hotelModal" tabindex="-1" aria-labelledby="hotelModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5" id="hotelModalLabel">BS Hotel Management</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>
                        A dynamic program that develops the operational, managerial and leadership
                        skills for a successful career in hospitality. Students learn hotel operations,
                        guest service, food and beverage management and sustainable practices.
                    </p>
                    <h3 class="h6 text-dm-green">Career Opportunities</h3>
                    <p class="mb-0 text-secondary">
                        Hotel Manager, Front Office Manager, Food and Beverage Director, Events
                        Coordinator, Sales and Marketing Manager, Guest Relations Manager
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="Contact.aspx" class="btn btn-dm-maroon">Apply Now</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="actModal" tabindex="-1" aria-labelledby="actModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5" id="actModalLabel">Associate in Computer Technology</h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>
                        Essential skills in computer systems, programming and networking. With a focus
                        on hands-on experience, students learn to tackle real-world problems and prepare
                        for entry-level positions in the tech industry.
                    </p>
                    <h3 class="h6 text-dm-green">Career Opportunities</h3>
                    <p class="mb-0 text-secondary">
                        Computer Support Specialist, Network Administrator, IT Technician, Software
                        Developer, Web Developer, Systems Analyst, Database Administrator
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="Contact.aspx" class="btn btn-dm-maroon">Apply Now</a>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
