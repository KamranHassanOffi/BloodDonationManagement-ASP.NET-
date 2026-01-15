<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landing.aspx.cs" Inherits="CCP_web.Landing" %>

<!DOCTYPE html>
<html>
<head>
    <title>BloodCare | Donate Blood, Save Lives</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="css/StyleSheet1.css" rel="stylesheet" />

    <!-- Landing Page ONLY Enhancements -->
    <style>
        .landing-page .hero h1 span {
            color: #ffcccc;
        }

        /* ===== Animations ===== */
        .fade-up {
            opacity: 0;
            transform: translateY(20px);
            animation: fadeUp 1s ease forwards;
        }

        .delay-1 { animation-delay: 0.2s; }
        .delay-2 { animation-delay: 0.4s; }
        .delay-3 { animation-delay: 0.6s; }

        @keyframes fadeUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ===== Stats ===== */
        .stats {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 40px;
            flex-wrap: wrap;
        }

        .stat-box {
            text-align: center;
            background: rgba(255,255,255,0.08);
            padding: 20px 30px;
            border-radius: 10px;
            min-width: 160px;
            transition: 0.3s ease;
        }

        .stat-box h3 {
            font-size: 32px;
            margin-bottom: 5px;
        }

        .stat-box:hover {
            transform: translateY(-6px);
        }

        /* ===== Features ===== */
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }

        .feature-card {
            background: rgba(255,255,255,0.07);
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            transition: 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-6px);
        }

        .feature-card h3 {
            margin-bottom: 10px;
            font-size: 20px;
        }

        /* ===== Steps ===== */
        .steps-wrap {
            display: flex;
            align-items: center;
            gap: 50px;
            flex-wrap: wrap;
        }

        .steps-text {
            flex: 1;
        }

        .steps-text ul {
            margin-top: 20px;
            padding-left: 20px;
        }

        .steps-text li {
            margin-bottom: 10px;
        }

        .steps-img {
            flex: 1;
            text-align: center;
        }

        .steps-img img {
            max-width: 100%;
            border-radius: 12px;
        }

        /* ===== Responsive polish ===== */
        @media (max-width: 768px) {
            .stats {
                gap: 20px;
            }

            .steps-wrap {
                text-align: center;
            }

            .steps-text ul {
                text-align: left;
                display: inline-block;
            }
        }
/* ===== HERO VIDEO BACKGROUND ===== */
.video-hero {
    position: relative;
    min-height: 100vh;
    overflow: hidden;
}

.video-hero video {
    position: absolute;
    top: 50%;
    left: 50%;
    min-width: 100%;
    min-height: 100%;
    width: auto;
    height: auto;
    transform: translate(-50%, -50%);
    object-fit: cover;
    z-index: -2;
}

/* Dark overlay for readability */
.video-hero::before {
    content: "";
    position: absolute;
    inset: 0;
    background: rgba(139, 0, 0, 0.85);
    z-index: -1;
}
/* ===== OVERRIDE HERO BACKGROUND WHEN VIDEO IS USED ===== */
.video-hero {
    background: none !important;
}

.video-hero video {
    z-index: -1;
}
.steps-cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 30px;
    margin-top: 40px;
}

.step-card {
    background: rgba(255,255,255,0.08);
    padding: 25px 20px;
    border-radius: 12px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    text-align: center;
}

.step-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
}

.step-number {
    width: 40px;
    height: 40px;
    background: #ff4d4d;
    color: white;
    border-radius: 50%;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 18px;
    margin-bottom: 15px;
}

.step-card h3 {
    margin-bottom: 12px;
}

.step-card ul {
    text-align: left;
    padding-left: 20px;
    list-style-type: disc;
}


        /* ===== Testimonials ===== */
.testimonials {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 30px;
    margin-top: 40px;
}

.testimonial-card {
    background: rgba(255,255,255,0.08);
    padding: 30px;
    border-radius: 12px;
    transition: 0.3s ease;
}

.testimonial-card:hover {
    transform: translateY(-6px);
}

.testimonial-card p {
    font-style: italic;
    margin-bottom: 15px;
}

.testimonial-author {
    font-weight: bold;
    color: #ffcccc;
}
/* ===== Testimonial Section Background ===== */
section.testimonials-section {
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('/images/testimonials-bg.jpg') center / cover no-repeat;
    padding: 80px 20px;
    border-radius: 0; /* keep it full width */
}

section.testimonials-section .testimonials {
    gap: 30px;
}

section.testimonials-section .testimonial-card {
    background: rgba(255,255,255,0.1); /* semi-transparent card */
    padding: 30px;
    border-radius: 12px;
    transition: transform 0.3s ease;
}

section.testimonials-section .testimonial-card:hover {
    transform: translateY(-6px);
}

/* =======================
   EMERGENCY CTA SECTION
======================= */
.section.cta-section {
    position: relative;
    padding: 80px 20px;
    background: linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
                url('../images/new-bg.jpg') center / cover no-repeat;
    color: #fff;
}

.section.cta-section::before {
    content: "";
    position: absolute;
    inset: 0;
    background: rgba(0,0,0,0.45); /* overlay */
    z-index: 1;
}

.section.cta-section > * {
    position: relative;
    z-index: 2;
}

/* CTA content stays centered */
.cta-center {
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
}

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

<body class="landing-page">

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
<!-- HERO WITH VIDEO -->
<section class="hero video-hero">

  
    <video autoplay muted loop playsinline>
        <source src="/images/blood-hero.mp4" type="video/mp4" />
    </video>

    <h1 class="fade-up">Donate Blood, <span>Save Lives</span></h1>

    <p class="fade-up delay-1">
        BloodCare connects voluntary donors with hospitals and patients
        during emergencies — fast, reliable, and life-saving.
    </p>

    <div class="fade-up delay-2" style="margin-top:20px;">
        <a href="Donation.aspx" class="btn" style="max-width:250px;display:inline-block;">
            Become a Donor
        </a>
        <br /><br />
        <a href="RequestBlood.aspx" class="btn" style="max-width:250px;display:inline-block;">
            Request Blood
        </a>
    </div>

    <!-- STATS -->
    <div class="stats fade-up delay-3">
        <div class="stat-box">
            <h3 data-count="5000">0</h3>
            <p>Registered Donors</p>
        </div>
        <div class="stat-box">
            <h3 data-count="1200">0</h3>
            <p>Lives Saved</p>
        </div>
        <div class="stat-box">
            <h3 data-count="50">0</h3>
            <p>Partner Hospitals</p>
        </div>
    </div>

</section>


<!-- WHY DONATE -->
<section id="why-donate" class="section why-bg">
    <div class="container">
        <h2 class="fade-up">Why Donate Blood?</h2>

        <div class="features fade-up delay-1">
            <div class="feature-card">
                <h3>Save Lives</h3>
                <p>
                    Your blood helps accident victims, surgical patients,
                    and mothers during childbirth.
                </p>
            </div>

            <div class="feature-card">
                <h3>Quick & Safe</h3>
                <p>
                    The donation process is simple, safe, and takes less
                    than an hour.
                </p>
            </div>

            <div class="feature-card">
                <h3>Community Impact</h3>
                <p>
                    Become a hero in your community by helping those
                    in urgent need.
                </p>
            </div>
        </div>
    </div>
</section>

    <!-- TESTIMONIALS -->
<!-- TESTIMONIALS -->
<section class="section testimonials-section">
    <div class="container">
        <h2>What People Say</h2>

        <div class="testimonials">
            <div class="testimonial-card">
                <p>“I received blood within minutes using BloodCare. It literally saved my brother’s life.”</p>
                <div class="testimonial-author">— Ayesha K., Karachi</div>
            </div>

            <div class="testimonial-card">
                <p>“Registering as a donor was easy, and I felt proud knowing I helped someone in need.”</p>
                <div class="testimonial-author">— Ali R., Lahore</div>
            </div>

            <div class="testimonial-card">
                <p>“Hospitals need fast access to donors. BloodCare makes that possible.”</p>
                <div class="testimonial-author">— Dr. Ahmed, City Hospital</div>
            </div>
        </div>
    </div>
</section>



<!-- HOW IT WORKS -->
<section class="section dark">
    <div class="container">
        <h2 class="fade-up">How BloodCare Works</h2>
        <p class="fade-up delay-1" style="text-align:center; max-width:700px; margin:auto;">
            BloodCare bridges the gap between donors and patients by providing a fast and reliable blood donation network.
        </p>

        <div class="steps-cards fade-up delay-2">
            <div class="step-card">
                <div class="step-number">1</div>
                <h3>Before the donation</h3>
                <ul>
                    <li>Be of age</li>
                    <li>Be in good health</li>
                    <li>Make an appointment online</li>
                    <li>Eat and drink properly</li>
                </ul>
            </div>

            <div class="step-card">
                <div class="step-number">2</div>
                <h3>On arrival</h3>
                <ul>
                    <li>Identity check</li>
                    <li>Fill in the questionnaire</li>
                    <li>Medical interview</li>
                    <li>Validation by the doctor</li>
                </ul>
            </div>

            <div class="step-card">
                <div class="step-number">3</div>
                <h3>The donation</h3>
                <ul>
                    <li>Care by a nurse</li>
                    <li>Installation and sampling</li>
                    <li>Between 420 and 480 ml</li>
                    <li>No more than 10 minutes</li>
                </ul>
            </div>

            <div class="step-card">
                <div class="step-number">4</div>
                <h3>After the donation</h3>
                <ul>
                    <li>Free snacks</li>
                    <li>Make sure you're healthy</li>
                    <li>Ready to go!</li>
                </ul>
            </div>
        </div>
    </div>
</section>


<!-- EMERGENCY CTA -->
<section class="section cta-section fade-up">
    <div class="container cta-center">
        <h2>Need Blood Urgently?</h2>
        <p>Every second matters. Find donors near you immediately.</p>
        <a href="RequestBlood.aspx" class="btn cta-btn">
            Request Blood Now
        </a>
    </div>
</section>


<!-- FOOTER -->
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


<!-- Counter Animation -->
<script>
    const counters = document.querySelectorAll('[data-count]');

    counters.forEach(counter => {
        const updateCount = () => {
            const target = +counter.getAttribute('data-count');
            const current = +counter.innerText;
            const increment = Math.ceil(target / 80);

            if (current < target) {
                counter.innerText = current + increment;
                setTimeout(updateCount, 30);
            } else {
                counter.innerText = target + "+";
            }
        };
        updateCount();
    });
</script>

</body>
</html>
