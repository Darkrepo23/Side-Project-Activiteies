<%@ Page Title="Contact" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="Contact.aspx.vb" Inherits="WebApplication1.Contact" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

    <!-- Page hero -->
    <section class="hero-gradient text-white py-5">
        <div class="container py-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-3">
                    <li class="breadcrumb-item"><a class="link-light" href="Default.aspx">Home</a></li>
                    <li class="breadcrumb-item active text-dm-cream" aria-current="page">Contact</li>
                </ol>
            </nav>
            <span class="badge bg-white text-dm-maroon mb-3 px-3 py-2 text-uppercase">We are here to help</span>
            <h1 class="display-4 fw-bold font-serif mb-2">Contact Us</h1>
            <p class="lead text-white-50 mb-0" style="max-width: 760px;">
                Take control of your future. Contact Datamex College of Saint Adeline today.
            </p>
        </div>
    </section>

    <!-- Branches -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <span class="text-dm-maroon fw-semibold text-uppercase small">Our Branches</span>
                <h2 class="display-6 fw-bold font-serif text-dm-green">Visit the Branch Nearest You</h2>
                <p class="text-secondary mb-0">Call or message your preferred branch for enrolment inquiries.</p>
            </div>
            <div class="row g-4">
                <div class="col-md-6 col-xl-3">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h3 class="h5 fw-bold text-dm-green">Fairview Branch</h3>
                            <p class="small text-secondary mb-2">
                                <i class="bi bi-geo-alt-fill text-dm-maroon me-1"></i>
                                85 Commonwealth Ave, Quezon City, 1118 Metro Manila
                            </p>
                            <p class="small mb-3">
                                <i class="bi bi-telephone-fill text-dm-maroon me-1"></i> 8921-8350
                            </p>
                            <a class="link-dm-green small fw-semibold" href="https://www.facebook.com/datamexcollegeofstadeline" target="_blank" rel="noopener">
                                <i class="bi bi-facebook"></i> Facebook Page
                            </a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h3 class="h5 fw-bold text-dm-green">Valenzuela Branch</h3>
                            <p class="small text-secondary mb-2">
                                <i class="bi bi-geo-alt-fill text-dm-maroon me-1"></i>
                                2nd Flr. Gotaco Bldg 2, 32 MacArthur Highway, Valenzuela, 1440
                            </p>
                            <p class="small mb-3">
                                <i class="bi bi-telephone-fill text-dm-maroon me-1"></i> 8292-7536
                            </p>
                            <a class="link-dm-green small fw-semibold" href="https://www.facebook.com/datamexcollegeofstadelinevalenzuela" target="_blank" rel="noopener">
                                <i class="bi bi-facebook"></i> Facebook Page
                            </a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h3 class="h5 fw-bold text-dm-green">Caloocan Branch</h3>
                            <p class="small text-secondary mb-2">
                                <i class="bi bi-geo-alt-fill text-dm-maroon me-1"></i>
                                357 J. Teodoro St, Cor 10th Ave, Caloocan
                            </p>
                            <p class="small mb-3">
                                <i class="bi bi-telephone-fill text-dm-maroon me-1"></i> 8366-1970
                            </p>
                            <a class="link-dm-green small fw-semibold" href="https://www.facebook.com/datamexcollegeofsaintadelinecaloocan" target="_blank" rel="noopener">
                                <i class="bi bi-facebook"></i> Facebook Page
                            </a>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h3 class="h5 fw-bold text-dm-green">Meycauayan Branch</h3>
                            <p class="small text-secondary mb-2">
                                <i class="bi bi-geo-alt-fill text-dm-maroon me-1"></i>
                                85 Requino St, Saluysoy, Meycauayan, 3023 Bulacan
                            </p>
                            <p class="small mb-3">
                                <i class="bi bi-phone-fill text-dm-maroon me-1"></i> (0951) 296-5086
                            </p>
                            <a class="link-dm-green small fw-semibold" href="https://www.facebook.com/datamexcollegeofstadelinemeycauayan" target="_blank" rel="noopener">
                                <i class="bi bi-facebook"></i> Facebook Page
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact form and info -->
    <section class="py-5">
        <div class="container">
            <div class="row g-4 align-items-stretch">
                <div class="col-lg-5">
                    <div class="bg-dm-green text-white rounded-4 p-4 p-lg-5 h-100">
                        <h2 class="display-6 fw-bold font-serif">Get in Touch</h2>
                        <p class="text-white-50">
                            We usually reply within one business day. You can also reach us through your
                            preferred branch.
                        </p>
                        <ul class="list-unstyled mb-0">
                            <li class="d-flex gap-3 mb-3">
                                <i class="bi bi-geo-alt-fill fs-4 text-dm-cream"></i>
                                <span><strong class="d-block">Branches</strong><span class="text-white-50">Fairview, Valenzuela, Caloocan, Meycauayan</span></span>
                            </li>
                            <li class="d-flex gap-3 mb-3">
                                <i class="bi bi-telephone-fill fs-4 text-dm-cream"></i>
                                <span><strong class="d-block">Call us</strong><span class="text-white-50">(02) 8921-8350</span></span>
                            </li>
                            <li class="d-flex gap-3">
                                <i class="bi bi-facebook fs-4 text-dm-cream"></i>
                                <span><strong class="d-block">Message us</strong><span class="text-white-50">Datamex College of Saint Adeline</span></span>
                            </li>
                        </ul>
                    </div>
                </div>

                <div class="col-lg-7">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body p-4 p-lg-5">
                            <h2 class="h3 fw-bold text-dm-green mb-3">Send Us a Message</h2>

                            <div class="form-floating mb-3">
                                <asp:TextBox ID="NameTextBox" runat="server" CssClass="form-control" placeholder="Your name" />
                                <label>Name</label>
                            </div>

                            <div class="form-floating mb-3">
                                <asp:TextBox ID="EmailTextBox" runat="server" CssClass="form-control" placeholder="name@example.com" />
                                <label>Email address</label>
                            </div>

                            <div class="form-floating mb-3">
                                <asp:TextBox ID="MessageTextBox" runat="server" CssClass="form-control" TextMode="MultiLine"
                                    Rows="5" placeholder="Your message" style="height: 150px;"></asp:TextBox>
                                <label>Message</label>
                            </div>

                            <asp:Button ID="SendButton" runat="server" Text="Send Message"
                                CssClass="btn btn-dm-green btn-lg w-100" OnClick="SendButton_Click" />

                            <asp:Panel ID="StatusPanel" runat="server" Visible="false"
                                CssClass="alert alert-success alert-dismissible fade show mt-3" role="alert">
                                <asp:Label ID="StatusLabel" runat="server" />
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to action -->
    <section class="bg-dm-maroon text-white py-5 text-center">
        <div class="container py-4">
            <h2 class="display-6 fw-bold font-serif">Your future starts here.</h2>
            <p class="lead mb-4 text-white-50">
                We are eager to assist you every step of the way.
            </p>
            <a href="Services.aspx" class="btn btn-light btn-lg px-4 text-dm-maroon fw-semibold">Explore Programs</a>
        </div>
    </section>

</asp:Content>
