<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="EmergencyInfo.aspx.cs" Inherits="WebApplication1.WebForm20" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Emergency Info Page Styles */
        .emergency-main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem 1rem;
        }

        /* Hero Section */
        .emergency-hero {
            text-align: center;
            padding: 3rem 2rem;
            border-radius: 25px;
            background: linear-gradient(135deg, rgba(255, 235, 238, 0.6), rgba(255, 245, 245, 0.4));
            border: 2px solid rgba(255, 138, 128, 0.3);
            backdrop-filter: blur(15px);
            box-shadow: 0 10px 30px rgba(244, 67, 54, 0.2);
            margin-bottom: 3rem;
            position: relative;
            overflow: hidden;
        }

        .emergency-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #ff5252, #ff1744, #ff5252);
            background-size: 300% 100%;
            animation: emergencyPulse 2s ease infinite;
        }

        @keyframes emergencyPulse {
            0%, 100% {
                background-position: 0% 50%;
            }
            50% {
                background-position: 100% 50%;
            }
        }

        .emergency-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            display: block;
            animation: urgentBounce 1.5s ease-in-out infinite;
        }

        @keyframes urgentBounce {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.15);
            }
        }

        .emergency-hero h1 {
            font-size: 3rem;
            font-weight: 700;
            color: #c62828;
            margin-bottom: 1rem;
            text-shadow: 1px 1px 2px rgba(255, 255, 255, 0.5);
        }

        .emergency-hero p {
            font-size: 1.2rem;
            color: #444;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.7;
        }

        /* Quick Access Section */
        .quick-access {
            display: flex;
            justify-content: center;
            margin-bottom: 3rem;
        }

        .access-card {
            background: linear-gradient(135deg, rgba(255, 240, 245, 0.9), rgba(255, 235, 238, 0.8));
            border: 3px solid rgba(255, 182, 193, 0.6);
            border-radius: 35px;
            padding: 3rem 2.5rem;
            text-align: center;
            backdrop-filter: blur(15px);
            box-shadow: 0 15px 40px rgba(255, 105, 135, 0.3);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            max-width: 500px;
            width: 100%;
        }

        .access-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #ff6b9d, #ff5252, #ff1744, #ff5252, #ff6b9d);
            background-size: 200% 100%;
            animation: shimmer 3s ease infinite;
        }

        @keyframes shimmer {
            0%, 100% {
                background-position: 0% 50%;
            }
            50% {
                background-position: 100% 50%;
            }
        }

        .access-card:hover {
            transform: translateY(-12px) scale(1.03);
            box-shadow: 0 20px 50px rgba(255, 82, 82, 0.4);
            border-color: rgba(255, 105, 135, 0.8);
        }

        .card-icon {
            font-size: 5rem;
            margin-bottom: 1.5rem;
            display: block;
            filter: drop-shadow(0 4px 8px rgba(255, 82, 82, 0.3));
            animation: gentleBounce 2s ease-in-out infinite;
        }

        @keyframes gentleBounce {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        .access-card h3 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #c62828;
            margin-bottom: 1rem;
            text-shadow: 0 2px 4px rgba(255, 255, 255, 0.5);
        }

        .access-card p {
            font-size: 1.1rem;
            color: #555;
            line-height: 1.7;
            margin-bottom: 2rem;
        }

        .access-button {
            display: inline-block;
            background: linear-gradient(135deg, #ff6b9d, #ff5252, #ff1744);
            background-size: 200% 200%;
            color: white;
            padding: 1.2rem 3.5rem;
            border-radius: 100px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.1rem;
            box-shadow: 0 8px 25px rgba(255, 23, 68, 0.4);
            transition: all 0.4s ease;
            border: 3px solid rgba(255, 255, 255, 0.3);
            animation: buttonGlow 3s ease infinite;
        }

        @keyframes buttonGlow {
            0%, 100% {
                background-position: 0% 50%;
            }
            50% {
                background-position: 100% 50%;
            }
        }

        .access-button:hover {
            background: linear-gradient(135deg, #ff1744, #d50000, #c62828);
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 12px 35px rgba(213, 0, 0, 0.5);
            color: white;
            border-color: rgba(255, 255, 255, 0.5);
        }

        /* Info Cards Section */
        .info-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .info-card {
            background: rgba(255, 255, 255, 0.25);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 20px;
            padding: 2rem;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 25px rgba(173, 216, 230, 0.2);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .info-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #81d4fa, #f48fb1);
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(129, 212, 250, 0.3);
        }

        .info-card h3 {
            font-size: 1.4rem;
            font-weight: 700;
            color: #00796b;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .info-card .icon {
            font-size: 1.5rem;
        }

        .info-card ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-card li {
            padding: 0.7rem 0;
            border-bottom: 1px solid rgba(129, 212, 250, 0.2);
            color: #444;
            font-size: 0.95rem;
            display: flex;
            align-items: flex-start;
            gap: 0.5rem;
        }

        .info-card li:last-child {
            border-bottom: none;
        }

        .info-card li::before {
            content: '✓';
            color: #00bcd4;
            font-weight: 700;
            font-size: 1.1rem;
        }

        /* Important Notice */
        .important-notice {
            background: linear-gradient(135deg, rgba(255, 235, 238, 0.8), rgba(255, 245, 245, 0.6));
            border: 2px solid rgba(255, 82, 82, 0.4);
            border-left: 6px solid #ff1744;
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 3rem;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 25px rgba(244, 67, 54, 0.2);
        }

        .important-notice h3 {
            font-size: 1.6rem;
            font-weight: 700;
            color: #c62828;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.7rem;
        }

        .important-notice p {
            font-size: 1.05rem;
            color: #444;
            line-height: 1.7;
            margin-bottom: 0.8rem;
        }

        .important-notice strong {
            color: #d32f2f;
        }

        /* CTA Section */
        .emergency-cta {
            background: rgba(255, 255, 255, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 25px;
            padding: 3rem 2.5rem;
            text-align: center;
            backdrop-filter: blur(15px);
            box-shadow: 0 10px 30px rgba(173, 216, 230, 0.3);
            position: relative;
            overflow: hidden;
        }

        .emergency-cta::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #f48fb1, #81d4fa, #f48fb1, #81d4fa);
            background-size: 300% 100%;
            animation: gradientShift 4s ease infinite;
        }

        @keyframes gradientShift {
            0%, 100% {
                background-position: 0% 50%;
            }
            50% {
                background-position: 100% 50%;
            }
        }

        .emergency-cta h2 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #d81b60;
            margin-bottom: 1rem;
        }

        .emergency-cta p {
            font-size: 1.15rem;
            color: #333;
            max-width: 650px;
            margin: 0 auto 2rem;
            line-height: 1.7;
        }

        .cta-button {
            display: inline-block;
            background: linear-gradient(135deg, #ec407a, #d81b60);
            color: white;
            padding: 1.2rem 3rem;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.15rem;
            box-shadow: 0 6px 20px rgba(236, 64, 122, 0.4);
            transition: all 0.3s ease;
            border: 3px solid rgba(255, 255, 255, 0.5);
        }

        .cta-button:hover {
            background: linear-gradient(135deg, #c2185b, #ad1457);
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 10px 30px rgba(236, 64, 122, 0.5);
            color: white;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .emergency-main-container {
                padding: 1.5rem 0.8rem;
            }

            .emergency-hero {
                padding: 2.5rem 1.5rem;
            }

            .emergency-hero h1 {
                font-size: 2.3rem;
            }

            .emergency-hero p {
                font-size: 1.05rem;
            }

            .emergency-icon {
                font-size: 3rem;
            }

            .quick-access {
                padding: 0 1rem;
            }

            .access-card {
                padding: 2rem 1.5rem;
            }

            .card-icon {
                font-size: 4rem;
            }

            .access-card h3 {
                font-size: 1.5rem;
            }

            .access-card p {
                font-size: 1rem;
            }

            .access-button {
                padding: 1rem 2.5rem;
            }

            .info-cards {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .emergency-cta {
                padding: 2.5rem 2rem;
            }

            .emergency-cta h2 {
                font-size: 2rem;
            }

            .cta-button {
                padding: 1rem 2.5rem;
                font-size: 1rem;
            }
        }

        @media (max-width: 480px) {
            .emergency-hero {
                padding: 2rem 1rem;
            }

            .emergency-hero h1 {
                font-size: 1.8rem;
            }

            .emergency-hero p {
                font-size: 0.95rem;
            }

            .emergency-icon {
                font-size: 2.5rem;
            }

            .access-card {
                padding: 1.5rem 1rem;
            }

            .card-icon {
                font-size: 3.5rem;
            }

            .access-card h3 {
                font-size: 1.3rem;
            }

            .access-card p {
                font-size: 0.95rem;
            }

            .access-button {
                padding: 0.9rem 2rem;
                font-size: 1rem;
            }

            .info-card h3 {
                font-size: 1.2rem;
            }

            .info-card li {
                font-size: 0.9rem;
            }

            .important-notice {
                padding: 1.5rem;
            }

            .important-notice h3 {
                font-size: 1.3rem;
            }

            .important-notice p {
                font-size: 0.95rem;
            }

            .emergency-cta {
                padding: 2rem 1.5rem;
            }

            .emergency-cta h2 {
                font-size: 1.7rem;
            }

            .emergency-cta p {
                font-size: 1rem;
            }

            .cta-button {
                padding: 0.9rem 2rem;
                font-size: 0.95rem;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="emergency-main-container">
        
        <!-- Hero Section -->
        <div class="emergency-hero">
            <span class="emergency-icon">🚨</span>
            <h1>Emergency Services</h1>
            <p>
                MumAlert provides 24/7 emergency assistance for pregnant women in rural areas. 
                When you need help, we're here to connect you with the nearest healthcare providers 
                and community responders.
            </p>
        </div>

        <!-- Quick Access Card -->
        <div class="quick-access">
            <div class="access-card">
                <span class="card-icon">🆘</span>
                <h3>Emergency Button</h3>
                <p>
                    One-tap emergency alert that instantly notifies nearby healthcare providers 
                    and community leaders of your location and situation.
                </p>
                <a href="Login.aspx" class="access-button">Access Emergency Button</a>
            </div>
        </div>

        <!-- Important Notice -->
        <div class="important-notice">
            <h3>⚠️ When to Use Emergency Services</h3>
            <p>
                <strong>Please use the emergency button if you experience any of these symptoms:</strong>
            </p>
            <p>
                • Severe abdominal pain or cramping<br>
                • Heavy bleeding or fluid leakage<br>
                • Severe headache with vision changes<br>
                • Decreased or no fetal movement<br>
                • High fever (over 38°C/100.4°F)<br>
                • Severe swelling in face, hands, or legs<br>
                • Difficulty breathing or chest pain<br>
                • Sudden severe pain anywhere<br>
                • Persistent vomiting
            </p>
            <p>
                <strong>Don't wait!</strong> Early response can save lives. Our emergency system is designed 
                to get you help quickly, even in remote areas.
            </p>
        </div>

        <!-- Info Cards -->
        <div class="info-cards">
            <div class="info-card">
                <h3><span class="icon">⚡</span> How It Works</h3>
                <ul>
                    <li>Press the emergency button on your dashboard</li>
                    <li>Your location is automatically shared</li>
                    <li>Nearest responders are instantly notified</li>
                    <li>You receive confirmation help is on the way</li>
                    <li>Track response status in real-time</li>
                </ul>
            </div>

            <div class="info-card">
                <h3><span class="icon">📱</span> What We Share</h3>
                <ul>
                    <li>Your exact GPS location</li>
                    <li>Your pregnancy stage and weeks</li>
                    <li>Your medical history (if available)</li>
                    <li>Your next of kin contact details</li>
                    <li>Any special medical conditions noted</li>
                </ul>
            </div>

            <div class="info-card">
                <h3><span class="icon">👨‍⚕️</span> Who Responds</h3>
                <ul>
                    <li>Registered healthcare providers</li>
                    <li>Nearby hospitals and clinics</li>
                    <li>Trained community health workers</li>
                    <li>Community leaders in your area</li>
                    <li>Emergency medical services (where available)</li>
                </ul>
            </div>
        </div>

        <!-- Call to Action -->
        <div class="emergency-cta">
            <h2>Register to Access Emergency Services</h2>
            <p>
                Create your MumAlert profile today to enable emergency services. 
                Having your information ready before an emergency can make all the difference.
            </p>
            <a href="Register.aspx" class="cta-button">Register Now →</a>
        </div>

    </div>
</asp:Content>