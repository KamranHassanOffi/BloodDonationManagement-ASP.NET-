<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestBlood.aspx.cs" Inherits="CCP_web.RequestBlood" %>



<!DOCTYPE html>
<html>
<head runat="server">
    <title>Request Blood | BloodCare</title>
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

<!-- PAGE HEADER -->
<section class="hero" style="min-height:40vh;">
    <h1>Request Blood</h1>
    <p>Urgent blood requests handled quickly</p>
</section>

<!-- REQUEST FORM -->
<section class="section dark">
    <div class="container">
        <h2>Blood Request Form</h2>

        <!-- Patient Name -->
        <asp:TextBox ID="txtPatientName" runat="server"
            CssClass="input" Placeholder="Patient Name" />

        <!-- Required Blood Group -->
        <asp:TextBox ID="txtReqBlood" runat="server"
            CssClass="input" Placeholder="Required Blood Group" />

        <!-- Quantity -->
        <asp:TextBox ID="txtQuantity" runat="server"
            CssClass="input" Placeholder="Quantity (units)" />

        <!-- City -->
        <asp:TextBox ID="txtReqCity" runat="server"
            CssClass="input" Placeholder="City" />

        <!-- Urgency -->
        <asp:DropDownList ID="ddlUrgency" runat="server"
            CssClass="input">
            <asp:ListItem>Normal</asp:ListItem>
            <asp:ListItem>Emergency</asp:ListItem>
        </asp:DropDownList>

        <!-- Hospital Name -->
        <asp:TextBox ID="txtHospital" runat="server"
            CssClass="input" Placeholder="Hospital Name" />

        <!-- Submit Button -->
        <asp:Button ID="btnRequest" runat="server"
            Text="Submit Blood Request"
            CssClass="btn"
            OnClick="btnRegister_Click"/>

        <hr />

<h3>Blood Requests</h3>

<asp:GridView ID="gvRequests" runat="server"
    AutoGenerateColumns="False"
    CssClass="table"
    EmptyDataText="No requests yet"
    DataKeyNames="Request_ID"
    OnRowDeleting="gvRequests_RowDeleting">

    <Columns>
        <asp:BoundField DataField="Patient_Name" HeaderText="Patient Name" />
        <asp:BoundField DataField="Hospital_Name" HeaderText="Hospital" />
        <asp:BoundField DataField="Blood_Group" HeaderText="Blood Group" />
        <asp:BoundField DataField="City" HeaderText="City" />
        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
        <asp:BoundField DataField="Urgency" HeaderText="Urgency" />

        
        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button ID="btnDelete" runat="server"
                    Text="Delete"
                    CommandName="Delete"
                    CssClass="btn btn-delete" />
            </ItemTemplate>
        </asp:TemplateField>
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

