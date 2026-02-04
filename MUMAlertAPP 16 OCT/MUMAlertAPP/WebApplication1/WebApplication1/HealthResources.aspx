<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="HealthResources.aspx.cs" Inherits="WebApplication1.WebForm24" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="HealthResourcesStyles.css" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="health-resources-container">
        <!-- Header -->
        <div class="resources-header">
            <div class="header-icon">🏥</div>
            <div class="header-content">
                <h1>Health Resources</h1>
                <p>Essential products, services, and facilities for your pregnancy journey</p>
            </div>
        </div>

        <!-- Quick Links Navigation -->
        <div class="quick-links">
            <a href="#products" class="quick-link-btn">
                <span class="link-icon">🛍️</span>
                <span>Baby Products</span>
            </a>
            <a href="#maternal-health" class="quick-link-btn">
                <span class="link-icon">💊</span>
                <span>Maternal Health</span>
            </a>
            <a href="#hospitals" class="quick-link-btn">
                <span class="link-icon">🏥</span>
                <span>EC Hospitals</span>
            </a>
            <a href="#clinics" class="quick-link-btn">
                <span class="link-icon">⚕️</span>
                <span>Clinics & Services</span>
            </a>
        </div>

        <!-- Baby Products Section -->
        <section id="products" class="section-container">
            <div class="section-header">
                <h2>
                    <span class="section-icon">🛍️</span>
                    Essential Baby Products
                </h2>
                <p class="section-subtitle">Quality products available in South Africa</p>
            </div>

            <div class="products-grid">
                <!-- Product Card 1 -->
                <div class="product-card">
                    <div class="product-badge">Best Seller</div>
                    <div class="product-image">👶</div>
                    <h3>Newborn Essentials Kit</h3>
                    <p class="product-description">Complete starter pack with onesies, blankets, nappies, and basic care items</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R499</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Dis-Chem</span>
                        <span class="retailer-tag">Clicks</span>
                        <span class="retailer-tag">Baby City</span>
                    </div>
                    <a href="https://www.google.com/search?q=Newborn+Essentials+Kit+Dis-Chem+Clicks+Baby+City+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>

                <!-- Product Card 2 -->
                <div class="product-card">
                    <div class="product-image">🍼</div>
                    <h3>Feeding Essentials</h3>
                    <p class="product-description">Bottles, sterilizers, breast pumps, and formula milk options</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R350</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Dis-Chem</span>
                        <span class="retailer-tag">Clicks</span>
                        <span class="retailer-tag">Makro</span>
                    </div>
                    <a href="https://www.google.com/search?q=Baby+Feeding+Essentials+bottles+breast+pump+Dis-Chem+Clicks+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>

                <!-- Product Card 3 -->
                <div class="product-card">
                    <div class="product-badge">Recommended</div>
                    <div class="product-image">🛏️</div>
                    <h3>Baby Cot & Bedding</h3>
                    <p class="product-description">Safe sleeping solutions including cots, mattresses, and bedding sets</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R1,299</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Baby City</span>
                        <span class="retailer-tag">Game</span>
                        <span class="retailer-tag">Makro</span>
                    </div>
                    <a href="https://www.google.com/search?q=Baby+Cot+Bedding+Baby+City+Game+Makro+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>

                <!-- Product Card 4 -->
                <div class="product-card">
                    <div class="product-image">🚼</div>
                    <h3>Nappies & Wipes</h3>
                    <p class="product-description">Bulk packs of disposable nappies and gentle baby wipes</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R199</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Dis-Chem</span>
                        <span class="retailer-tag">Clicks</span>
                        <span class="retailer-tag">Pick n Pay</span>
                    </div>
                    <a href="https://www.google.com/search?q=Baby+Nappies+Wipes+bulk+Dis-Chem+Clicks+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>

                <!-- Product Card 5 -->
                <div class="product-card">
                    <div class="product-image">🧴</div>
                    <h3>Baby Care Products</h3>
                    <p class="product-description">Lotions, shampoos, soaps, and skincare essentials for sensitive skin</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R149</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Dis-Chem</span>
                        <span class="retailer-tag">Clicks</span>
                        <span class="retailer-tag">Checkers</span>
                    </div>
                    <a href="https://www.google.com/search?q=Baby+Care+Products+lotion+shampoo+Dis-Chem+Clicks+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>

                <!-- Product Card 6 -->
                <div class="product-card">
                    <div class="product-image">👕</div>
                    <h3>Baby Clothing</h3>
                    <p class="product-description">Comfortable clothing for newborns to 12 months</p>
                    <div class="product-price">
                        <span class="price-label">From</span>
                        <span class="price">R89</span>
                    </div>
                    <div class="product-retailers">
                        <span class="retailer-tag">Ackermans</span>
                        <span class="retailer-tag">PEP</span>
                        <span class="retailer-tag">Mr Price</span>
                    </div>
                    <a href="https://www.google.com/search?q=Baby+Clothing+newborn+Ackermans+PEP+Mr+Price+South+Africa" target="_blank" class="product-btn">View Options</a>
                </div>
            </div>
        </section>

        <!-- Maternal Health Section -->
        <section id="maternal-health" class="section-container">
            <div class="section-header">
                <h2>
                    <span class="section-icon">💊</span>
                    Maternal Health Resources
                </h2>
                <p class="section-subtitle">Essential health services and supplements for expectant mothers</p>
            </div>

            <div class="health-services-grid">
                <!-- Free Public Services -->
                <div class="service-card featured">
                    <div class="service-icon">🏥</div>
                    <h3>Free Public Health Services</h3>
                    <ul class="service-list">
                        <li>✓ Free antenatal care at all public clinics</li>
                        <li>✓ Free delivery at public hospitals</li>
                        <li>✓ Free immunizations for baby</li>
                        <li>✓ Free HIV/AIDS testing and treatment</li>
                        <li>✓ Free prenatal vitamins (folic acid, iron)</li>
                        <li>✓ Free postnatal check-ups (6 weeks)</li>
                    </ul>
                    <div class="service-price">FREE</div>
                    <p class="service-note">Available at all Eastern Cape public healthcare facilities</p>
                </div>

                <!-- Prenatal Vitamins -->
                <div class="service-card">
                    <div class="service-icon">💊</div>
                    <h3>Prenatal Vitamins & Supplements</h3>
                    <ul class="service-list">
                        <li><strong>Folic Acid (5mg):</strong> R45-R120</li>
                        <li><strong>Pregnancy Multivitamins:</strong> R150-R350</li>
                        <li><strong>Iron Supplements:</strong> R65-R180</li>
                        <li><strong>Calcium Tablets:</strong> R89-R200</li>
                        <li><strong>Omega-3 DHA:</strong> R180-R400</li>
                    </ul>
                    <div class="service-note">Available at Clicks, Dis-Chem, and public clinics (free)</div>
                </div>

                <!-- Ultrasound Services -->
                <div class="service-card">
                    <div class="service-icon">🔬</div>
                    <h3>Ultrasound Scans</h3>
                    <ul class="service-list">
                        <li><strong>Public Hospital:</strong> Free</li>
                        <li><strong>Private Scan (2D):</strong> R450-R800</li>
                        <li><strong>3D/4D Scan:</strong> R800-R1,500</li>
                        <li><strong>Gender Reveal Scan:</strong> R500-R900</li>
                    </ul>
                    <div class="service-note">Book early for private scans</div>
                </div>

                <!-- Lab Tests -->
                <div class="service-card">
                    <div class="service-icon">🧪</div>
                    <h3>Laboratory Tests</h3>
                    <ul class="service-list">
                        <li><strong>Blood Tests (Full Panel):</strong> Free/R350-R650</li>
                        <li><strong>Glucose Test:</strong> Free/R180-R300</li>
                        <li><strong>HIV Test:</strong> Free</li>
                        <li><strong>STI Screening:</strong> Free/R400-R800</li>
                        <li><strong>Genetic Screening:</strong> R1,200-R3,500</li>
                    </ul>
                    <div class="service-note">Most basic tests free at public facilities</div>
                </div>
            </div>
        </section>

        <!-- Eastern Cape Hospitals Section -->
        <section id="hospitals" class="section-container">
            <div class="section-header">
                <h2>
                    <span class="section-icon">🏥</span>
                    Eastern Cape Public Hospitals
                </h2>
                <p class="section-subtitle">Maternity services at major public hospitals</p>
            </div>

            <div class="hospitals-grid">
                <!-- Hospital Card 1 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Frere Hospital</h3>
                        <span class="hospital-badge">Tertiary</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> East London, Buffalo City Metro</p>
                        <p><strong>📞 Phone:</strong> 043 709 2000</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ High-risk pregnancy care</li>
                            <li>✓ Neonatal ICU (NICU)</li>
                            <li>✓ Caesarean sections</li>
                            <li>✓ Specialist obstetric care</li>
                        </ul>
                    </div>
                </div>

                <!-- Hospital Card 2 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Cecilia Makiwane Hospital</h3>
                        <span class="hospital-badge">Regional</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> Mdantsane, East London</p>
                        <p><strong>📞 Phone:</strong> 043 708 2000</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ Normal deliveries</li>
                            <li>✓ Antenatal care</li>
                            <li>✓ Postnatal care</li>
                            <li>✓ Family planning</li>
                        </ul>
                    </div>
                </div>

                <!-- Hospital Card 3 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Dora Nginza Hospital</h3>
                        <span class="hospital-badge">Regional</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> Zwide, Gqeberha (Port Elizabeth)</p>
                        <p><strong>📞 Phone:</strong> 041 406 4111</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ Comprehensive maternity ward</li>
                            <li>✓ Normal and assisted deliveries</li>
                            <li>✓ PMTCT services</li>
                            <li>✓ Postnatal follow-up</li>
                        </ul>
                    </div>
                </div>

                <!-- Hospital Card 4 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Livingstone Hospital</h3>
                        <span class="hospital-badge">Tertiary</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> Korsten, Gqeberha (Port Elizabeth)</p>
                        <p><strong>📞 Phone:</strong> 041 405 2111</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ High-risk pregnancies</li>
                            <li>✓ Neonatal care unit</li>
                            <li>✓ Emergency caesareans</li>
                            <li>✓ Specialist consultations</li>
                        </ul>
                    </div>
                </div>

                <!-- Hospital Card 5 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Nelson Mandela Academic Hospital</h3>
                        <span class="hospital-badge">Tertiary</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> Mthatha</p>
                        <p><strong>📞 Phone:</strong> 047 502 4000</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ Teaching hospital facilities</li>
                            <li>✓ Advanced obstetric care</li>
                            <li>✓ Neonatal intensive care</li>
                            <li>✓ Maternal fetal medicine</li>
                        </ul>
                    </div>
                </div>

                <!-- Hospital Card 6 -->
                <div class="hospital-card">
                    <div class="hospital-header">
                        <h3>Butterworth Hospital</h3>
                        <span class="hospital-badge">District</span>
                    </div>
                    <div class="hospital-details">
                        <p><strong>📍 Location:</strong> Butterworth</p>
                        <p><strong>📞 Phone:</strong> 047 401 9000</p>
                        <p><strong>⏰ Maternity:</strong> 24/7 Emergency</p>
                    </div>
                    <div class="hospital-services">
                        <h4>Services:</h4>
                        <ul>
                            <li>✓ Basic maternity care</li>
                            <li>✓ Normal deliveries</li>
                            <li>✓ Antenatal clinic</li>
                            <li>✓ Postnatal services</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- Clinics & Additional Services -->
        <section id="clinics" class="section-container">
            <div class="section-header">
                <h2>
                    <span class="section-icon">⚕️</span>
                    Clinics & Community Health Centers
                </h2>
                <p class="section-subtitle">Accessible antenatal care near you</p>
            </div>

            <div class="info-cards-grid">
                <div class="info-card">
                    <div class="info-icon">🏥</div>
                    <h3>Community Health Centers (CHCs)</h3>
                    <p>Full antenatal care, delivery facilities (low-risk), postnatal care, and family planning</p>
                    <div class="info-highlight">All services FREE</div>
                </div>

                <div class="info-card">
                    <div class="info-icon">⚕️</div>
                    <h3>Primary Health Care Clinics</h3>
                    <p>Regular antenatal check-ups, basic tests, vitamins, and referrals to hospitals for delivery</p>
                    <div class="info-highlight">All services FREE</div>
                </div>

                <div class="info-card">
                    <div class="info-icon">🚑</div>
                    <h3>Emergency Transport</h3>
                    <p>Free ambulance services for pregnant women in labor or emergencies</p>
                    <div class="info-highlight">Call 10177</div>
                </div>

                <div class="info-card">
                    <div class="info-icon">📋</div>
                    <h3>What to Bring to Hospital</h3>
                    <ul class="checklist">
                        <li>✓ ID book or birth certificate</li>
                        <li>✓ Clinic card/antenatal records</li>
                        <li>✓ Hospital card (if you have one)</li>
                        <li>✓ Sanitary pads</li>
                        <li>✓ Baby clothes and blankets</li>
                        <li>✓ Toiletries</li>
                    </ul>
                </div>
            </div>
        </section>

        <!-- Important Notice -->
        <div class="important-notice">
            <div class="notice-icon">ℹ️</div>
            <div class="notice-content">
                <h3>Important Information</h3>
                <p><strong>All public healthcare services for pregnancy and childbirth are FREE in South Africa.</strong> You don't need medical aid to access quality maternity care. Visit your nearest clinic to start your antenatal care as soon as you confirm pregnancy.</p>
                <p class="notice-tip"><strong>Tip:</strong> Start antenatal care early (before 12 weeks) for the best outcomes for you and your baby!</p>
            </div>
        </div>
    </div>
</asp:Content>
