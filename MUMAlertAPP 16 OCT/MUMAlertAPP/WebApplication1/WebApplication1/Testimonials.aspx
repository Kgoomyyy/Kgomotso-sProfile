<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Testimonials.aspx.cs" Inherits="WebApplication1.WebForm19" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="masterstylesheet.css" rel="stylesheet" />
   <style> 
       /* Testimonials Page Styles */
        .testimonials-main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem 1rem;
        }

        /* Hero Header Section */
        .testimonials-hero {
            text-align: center;
            padding: 3rem 2rem;
            border-radius: 25px;
            background: rgba(255, 255, 255, 0.25);
            border: 1px solid rgba(255, 255, 255, 0.4);
            backdrop-filter: blur(15px);
            box-shadow: 0 10px 30px rgba(173, 216, 230, 0.3);
            margin-bottom: 3rem;
            position: relative;
            overflow: hidden;
        }

        .testimonials-hero::before {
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

        .hero-emoji {
            font-size: 4rem;
            margin-bottom: 1rem;
            display: block;
            animation: heartPulse 2s ease-in-out infinite;
            filter: drop-shadow(0 4px 12px rgba(255, 192, 203, 0.5));
        }

        @keyframes heartPulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.1);
            }
        }

        .testimonials-hero h1 {
            font-size: 3rem;
            font-weight: 700;
            color: #d81b60;
            margin-bottom: 1rem;
            text-shadow: 1px 1px 2px rgba(255, 255, 255, 0.4);
        }

        .testimonials-hero p {
            font-size: 1.2rem;
            color: #333;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.7;
        }

        /* Stats Bar */
        .stats-bar {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }

        .stat-box {
            background: rgba(255, 255, 255, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 20px;
            padding: 1.8rem 1.5rem;
            text-align: center;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 20px rgba(173, 216, 230, 0.25);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-box::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #81d4fa, #f48fb1);
        }

        .stat-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(255, 192, 203, 0.35);
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            color: #00bcd4;
            display: block;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 0.95rem;
            color: #004d40;
            font-weight: 600;
        }

        /* Testimonials Grid */
        .testimonials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        /* Testimonial Card */
        .testimonial-card {
            background: rgba(255, 255, 255, 0.25);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 25px;
            padding: 2.5rem;
            backdrop-filter: blur(15px);
            box-shadow: 0 10px 30px rgba(173, 216, 230, 0.25);
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }

        .testimonial-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
        }

        .testimonial-card:nth-child(odd)::before {
            background: linear-gradient(90deg, #f48fb1, #ff85c1);
        }

        .testimonial-card:nth-child(even)::before {
            background: linear-gradient(90deg, #81d4fa, #4dd0e1);
        }

        .testimonial-card::after {
            content: '"';
            position: absolute;
            top: 30px;
            left: 30px;
            font-size: 6rem;
            font-family: Georgia, serif;
            color: rgba(129, 212, 250, 0.15);
            line-height: 1;
            z-index: 0;
        }

        .testimonial-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 15px 40px rgba(255, 192, 203, 0.4);
        }

        /* Card Header */
        .card-header {
            display: flex;
            align-items: center;
            margin-bottom: 1.5rem;
            position: relative;
            z-index: 1;
        }

        .user-avatar {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            font-weight: 700;
            color: white;
            margin-right: 1.2rem;
            flex-shrink: 0;
            border: 3px solid white;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
        }

        .testimonial-card:nth-child(odd) .user-avatar {
            background: linear-gradient(135deg, #f48fb1, #ec407a);
        }

        .testimonial-card:nth-child(even) .user-avatar {
            background: linear-gradient(135deg, #81d4fa, #4dd0e1);
        }

        .user-info {
            flex: 1;
        }

        .user-name {
            font-size: 1.3rem;
            font-weight: 700;
            color: #004d40;
            margin-bottom: 0.3rem;
        }

        .user-location {
            font-size: 0.9rem;
            color: #00796b;
            display: flex;
            align-items: center;
            gap: 0.4rem;
            margin-bottom: 0.3rem;
        }

        .pregnancy-stage {
            font-size: 0.85rem;
            color: #ec407a;
            font-weight: 600;
            font-style: italic;
        }

        /* Star Rating */
        .rating {
            display: flex;
            gap: 0.3rem;
            margin-bottom: 1.2rem;
            position: relative;
            z-index: 1;
        }

        .star {
            color: #FFD700;
            font-size: 1.3rem;
            filter: drop-shadow(0 2px 4px rgba(255, 215, 0, 0.3));
        }

        /* Testimonial Text */
        .testimonial-text {
            font-size: 1.05rem;
            line-height: 1.8;
            color: #333;
            margin-bottom: 1.5rem;
            position: relative;
            z-index: 1;
            font-weight: 400;
        }

        /* Feature Tags */
        .feature-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 0.6rem;
            position: relative;
            z-index: 1;
        }

        .tag {
            background: rgba(255, 255, 255, 0.5);
            border: 2px solid rgba(129, 212, 250, 0.5);
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            color: #00796b;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .tag:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(129, 212, 250, 0.4);
            border-color: #4dd0e1;
        }

        /* Call to Action Section */
        .cta-section {
            background: rgba(255, 255, 255, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 25px;
            padding: 3rem 2.5rem;
            text-align: center;
            backdrop-filter: blur(15px);
            box-shadow: 0 10px 30px rgba(173, 216, 230, 0.3);
            position: relative;
            overflow: hidden;
            margin-top: 3rem;
        }

        .cta-section::before {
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

        .cta-section h2 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #d81b60;
            margin-bottom: 1rem;
        }

        .cta-section p {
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

        /* Trust Badge */
        .trust-badge {
            background: rgba(255, 255, 255, 0.4);
            border: 2px solid rgba(255, 255, 255, 0.6);
            border-radius: 20px;
            padding: 1.5rem;
            text-align: center;
            backdrop-filter: blur(12px);
            margin-bottom: 3rem;
        }

        .trust-badge p {
            margin: 0;
            font-size: 1.1rem;
            color: #004d40;
            font-weight: 600;
        }

        .trust-badge .icon {
            font-size: 2rem;
            margin-bottom: 0.5rem;
            display: block;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .testimonials-main-container {
                padding: 1.5rem 0.8rem;
            }

            .testimonials-hero {
                padding: 2.5rem 1.5rem;
            }

            .testimonials-hero h1 {
                font-size: 2.3rem;
            }

            .testimonials-hero p {
                font-size: 1.05rem;
            }

            .testimonials-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .testimonial-card {
                padding: 2rem;
            }

            .user-avatar {
                width: 60px;
                height: 60px;
                font-size: 1.5rem;
            }

            .user-name {
                font-size: 1.15rem;
            }

            .testimonial-text {
                font-size: 1rem;
            }

            .cta-section {
                padding: 2.5rem 2rem;
            }

            .cta-section h2 {
                font-size: 2rem;
            }

            .cta-button {
                padding: 1rem 2.5rem;
                font-size: 1rem;
            }
        }

        @media (max-width: 480px) {
            .hero-emoji {
                font-size: 3rem;
            }

            .testimonials-hero h1 {
                font-size: 1.8rem;
            }

            .testimonials-hero p {
                font-size: 0.95rem;
            }

            .stats-bar {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .stat-number {
                font-size: 2rem;
            }

            .testimonial-card {
                padding: 1.5rem;
            }

            .testimonial-card::after {
                font-size: 4rem;
                top: 20px;
                left: 20px;
            }

            .user-avatar {
                width: 55px;
                height: 55px;
                font-size: 1.3rem;
                margin-right: 1rem;
            }

            .user-name {
                font-size: 1.05rem;
            }

            .user-location,
            .pregnancy-stage {
                font-size: 0.8rem;
            }

            .testimonial-text {
                font-size: 0.95rem;
            }

            .tag {
                font-size: 0.75rem;
                padding: 0.4rem 0.8rem;
            }

            .cta-section {
                padding: 2rem 1.5rem;
            }

            .cta-section h2 {
                font-size: 1.7rem;
            }

            .cta-section p {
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
    <div class="testimonials-main-container">
        
        <!-- Hero Header -->
        <div class="testimonials-hero">
            <span class="hero-emoji">💕</span>
            <h1>Real Stories from Real Mums</h1>
            <p>
                Hear from pregnant women across rural South Africa who have found hope, 
                support, and community through MumAlert. Their journeys inspire us every day.
            </p>
        </div>

        <!-- Trust Badge -->
        <div class="trust-badge">
            <span class="icon">✓</span>
            <p>Trusted by mothers in over 45 rural villages across the Eastern Cape</p>
        </div>

        <!-- Stats Bar -->
        <div class="stats-bar">
            <div class="stat-box">
                <span class="stat-number">250+</span>
                <span class="stat-label">Active Users</span>
            </div>
            <div class="stat-box">
                <span class="stat-number">98%</span>
                <span class="stat-label">Satisfaction Rate</span>
            </div>
            <div class="stat-box">
                <span class="stat-number">1,500+</span>
                <span class="stat-label">Community Posts</span>
            </div>
            <div class="stat-box">
                <span class="stat-number">24/7</span>
                <span class="stat-label">Support Available</span>
            </div>
        </div>

        <!-- Testimonials Grid -->
        <div class="testimonials-grid">
            
            <!-- Testimonial 1 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">NM</div>
                    <div class="user-info">
                        <div class="user-name">Nomsa Mthembu</div>
                        <div class="user-location">
                            📍 Mqanduli, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">32 weeks pregnant</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "Before MumAlert, I felt so alone during my pregnancy. The nearest clinic is 15km away, 
                    and I couldn't afford to go often. Now I can track my pregnancy, get health tips, 
                    and chat with other mamas who understand. This app truly changed my life!"
                </p>
                <div class="feature-tags">
                    <span class="tag">Health Tips</span>
                    <span class="tag">Community Support</span>
                    <span class="tag">Clinic Reminders</span>
                </div>
            </div>

            <!-- Testimonial 2 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">TN</div>
                    <div class="user-info">
                        <div class="user-name">Thandiwe Ndlovu</div>
                        <div class="user-location">
                            📍 Lusikisiki, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">18 weeks pregnant</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "I was confused about which foods to eat during pregnancy. MumAlert gave me clear 
                    nutrition guides for my trimester that I can read offline. The community helped me 
                    understand what to expect. I feel so much more confident now!"
                </p>
                <div class="feature-tags">
                    <span class="tag">Nutrition Guides</span>
                    <span class="tag">Offline Access</span>
                    <span class="tag">Weekly Updates</span>
                </div>
            </div>

            <!-- Testimonial 3 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">ZD</div>
                    <div class="user-info">
                        <div class="user-name">Zintle Dlamini</div>
                        <div class="user-location">
                            📍 Cofimvaba, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">First-time mum, 25 weeks</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "As a first-time mother, I had so many fears and questions. The community chat 
                    connected me with experienced mothers who gave me practical advice. The emergency 
                    button gives me peace of mind knowing help is just a tap away!"
                </p>
                <div class="feature-tags">
                    <span class="tag">Community Chat</span>
                    <span class="tag">Emergency Button</span>
                    <span class="tag">Peer Support</span>
                </div>
            </div>

            <!-- Testimonial 4 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">LM</div>
                    <div class="user-info">
                        <div class="user-name">Lindiwe Mabaso</div>
                        <div class="user-location">
                            📍 Mount Ayliff, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">Third pregnancy, 29 weeks</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "Even with two children already, every pregnancy is different! MumAlert helps me 
                    remember clinic appointments and tracks my baby's development week by week. 
                    I love sharing the guides with other pregnant women in my village!"
                </p>
                <div class="feature-tags">
                    <span class="tag">Appointment Tracking</span>
                    <span class="tag">Baby Development</span>
                    <span class="tag">Shareable Content</span>
                </div>
            </div>

            <!-- Testimonial 5 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">SM</div>
                    <div class="user-info">
                        <div class="user-name">Siphokazi Madikizela</div>
                        <div class="user-location">
                            📍 Engcobo, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">22 weeks pregnant</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "I felt overwhelmed and alone at the start of my pregnancy. MumAlert connected me 
                    with counseling services and showed me I'm not alone. The supportive community 
                    has been a blessing. Thank you for creating this platform!"
                </p>
                <div class="feature-tags">
                    <span class="tag">Mental Health Support</span>
                    <span class="tag">Counseling Links</span>
                    <span class="tag">Emotional Wellness</span>
                </div>
            </div>

            <!-- Testimonial 6 -->
            <div class="testimonial-card">
                <div class="card-header">
                    <div class="user-avatar">AM</div>
                    <div class="user-info">
                        <div class="user-name">Asanda Mali</div>
                        <div class="user-location">
                            📍 Libode, Eastern Cape
                        </div>
                        <div class="pregnancy-stage">35 weeks pregnant</div>
                    </div>
                </div>
                <div class="rating">
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                    <span class="star">⭐</span>
                </div>
                <p class="testimonial-text">
                    "MumAlert is like having a midwife in my pocket! When I had concerns late at night, 
                    the information I needed was right there. The profile feature keeps all my medical 
                    information organized and easy to access during clinic visits!"
                </p>
                <div class="feature-tags">
                    <span class="tag">24/7 Access</span>
                    <span class="tag">Medical Records</span>
                    <span class="tag">Health Information</span>
                </div>
            </div>

        </div>

        <!-- Call to Action -->
        <div class="cta-section">
            <h2>Your Story Could Be Next 💙</h2>
            <p>
                Join thousands of mothers who have found support, guidance, and community 
                through MumAlert. Start your journey to a healthier, happier pregnancy today.
            </p>
            <a href="Register.aspx" class="cta-button">Join MumAlert Today →</a>
        </div>

    </div>
</asp:Content>