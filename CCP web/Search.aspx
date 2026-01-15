<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="CCP_web.Search" %>



<!DOCTYPE html>
<html>
<head runat="server">
    <title>Search Donor | BloodCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="css/StyleSheet1.css" rel="stylesheet" />

    <style>
            /* ======================
   FOOTER STYLES
====================== */
/* ======================
   COMPACT DARK FOOTER
====================== */
.site-footer {
    background: linear-gradient(180deg, #1a0000, #0d0000);
    color: #e6e6e6;
    padding: 35px 20px 15px;   /* REDUCED HEIGHT */
    font-size: 14px;
}

.footer-container {
    max-width: 1200px;
    margin: auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 25px;               /* tighter spacing */
}

.footer-col h3 {
    margin-bottom: 10px;
    font-size: 17px;
    color: #ff9999;
}

.footer-col p {
    font-size: 13px;
    line-height: 1.5;
    margin-bottom: 0;
}

.footer-col ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.footer-col ul li {
    margin-bottom: 6px;      /* tighter list */
}

.footer-col ul li a {
    color: #d9d9d9;
    text-decoration: none;
    font-size: 13px;
    transition: color 0.25s;
}

.footer-col ul li a:hover {
    color: #ff4d4d;
}

/* CTA BUTTON – DARKER */
.footer-btn {
    display: inline-block;
    margin-top: 10px;
    padding: 8px 16px;
    background: #b30000;
    color: #fff;
    text-decoration: none;
    border-radius: 5px;
    font-size: 13px;
    transition: background 0.3s;
}

.footer-btn:hover {
    background: #ff3333;
}

/* BOTTOM BAR – VERY COMPACT */
.footer-bottom {
    border-top: 1px solid rgba(255,255,255,0.1);
    margin-top: 25px;
    padding-top: 8px;
    text-align: center;
    font-size: 12px;
    color: #bfbfbf;
}

/* MOBILE */
@media (max-width: 600px) {
    .site-footer {
        padding: 30px 15px 12px;
    }

    .footer-col {
        text-align: center;
    }

    .footer-btn {
        width: 100%;
    }
}
    </style>
</head>

<body>
<form id="form1" runat="server">

<!-- NAVBAR -->
<header>
    <div class="logo">BloodCare</div>
    <nav>
        <a href="Landing.aspx">Home</a>
        <a href="Donation.aspx">Become a Donor</a>
        <a href="RequestBlood.aspx">Request Blood</a>
        <a href="Search.aspx">Search Donor</a>
        
    </nav>
</header>

<!-- HERO -->
<section class="hero" style="min-height:40vh;">
    <h1>Search Available Donors</h1>
    <p>Find donors who are ready to donate</p>
</section>

<!-- SEARCH FORM -->
<section class="section">
    <div class="container">

        <h2>Search Donor</h2>

        <!-- Blood Group -->
        <asp:TextBox ID="txtSearchBlood" runat="server"
            CssClass="input" Placeholder="Blood Group (e.g. A+)" />

        <!-- City -->
        <asp:TextBox ID="txtSearchCity" runat="server"
            CssClass="input" Placeholder="City" />

        <!-- Search Button -->
        <asp:Button ID="btnSearch" runat="server"
            Text="Search"
            CssClass="btn"
            OnClick="btnSearch_Click" />

        <br /><br />

        <!-- RESULTS -->
<asp:GridView ID="gvDonors" runat="server"
    AutoGenerateColumns="False"
    CssClass="donor-grid"
    EmptyDataText="No available donors found"
    DataKeyNames="DonorID"
    GridLines="Both">

    <HeaderStyle CssClass="donor-header" />
    <RowStyle CssClass="donor-row" />
    <AlternatingRowStyle CssClass="donor-alt-row" />

    <Columns>
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
        <asp:BoundField DataField="City" HeaderText="City" />
        <asp:BoundField DataField="Contact" HeaderText="Contact" />
        <asp:CheckBoxField DataField="Availability" HeaderText="Available" />
    </Columns>
</asp:GridView>









    </div>
</section>

<!-- FOOTER -->
<footer class="site-footer">
    <div class="footer-container">

        <!-- ABOUT -->
        <div class="footer-col">
            <h3>BloodCare</h3>
            <p>
                BloodCare is a life-saving blood donation platform that connects
                voluntary donors with hospitals and patients during emergencies.
                Our mission is to make blood accessible when every second matters.
            </p>
        </div>

        <!-- QUICK LINKS -->
        <div class="footer-col">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="Landing.aspx">Home</a></li>
                <li><a href="Donation.aspx">Become a Donor</a></li>
                <li><a href="RequestBlood.aspx">Request Blood</a></li>
                <li><a href="Search.aspx">Search Donor</a></li>
            </ul>
        </div>

        <!-- HOW IT HELPS -->
        <div class="footer-col">
            <h3>Why BloodCare?</h3>
            <ul>
                <li>Fast emergency response</li>
                <li>Verified voluntary donors</li>
                <li>Hospital collaboration</li>
                <li>Safe and reliable process</li>
            </ul>
        </div>

        <!-- CONTACT / TRUST -->
        <div class="footer-col">
            <h3>Emergency Support</h3>
            <p>
                Need blood urgently?  
                Our system helps you find donors nearby within minutes.
            </p>
            <a href="RequestBlood.aspx" class="footer-btn">
                Request Blood Now
            </a>
        </div>

    </div>

    <!-- BOTTOM BAR -->
    <div class="footer-bottom">
        <p>© 2025 BloodCare. All Rights Reserved.</p>
        <p>Saving Lives Together • Karachi • Lahore • Pakistan</p>
    </div>
</footer>

</form>
</body>
</html>
