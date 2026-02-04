<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="Privacy.aspx.cs" Inherits="WebApplication1.WebForm23" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="PrivacyStyles.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="security-container">
        <!-- Header -->
        <div class="security-header">
            <h1>🔒 Privacy & Security Guide</h1>
            <p>Protecting Your Personal Information During Your Pregnancy Journey</p>
        </div>

        <!-- Introduction -->
        <div class="intro-section">
            <h3>⚠️ Why This Matters</h3>
            <p>
                Your pregnancy is a special time, and your personal health information is incredibly sensitive. 
                Cyber criminals often target expecting mothers because they know you're sharing medical data, 
                making purchases for baby items, and joining online communities. Let's make sure your information stays safe!
            </p>
        </div>

        <!-- Tips Grid -->
        <div class="tips-grid">
            <!-- Password Security -->
            <div class="tip-card">
                <span class="tip-icon">🔑</span>
                <h3>Create Strong Passwords</h3>
                <div class="tip-content">
                    <p><strong>Your password is your first line of defense!</strong></p>
                    <ul class="tip-list">
                        <li>Use at least 12 characters</li>
                        <li>Mix uppercase, lowercase, numbers, and symbols</li>
                        <li>Avoid personal information (baby's due date, your name, pet names)</li>
                        <li>Never reuse passwords across different websites</li>
                        <li>Consider using a password manager like LastPass or 1Password</li>
                    </ul>
                    <div class="highlight-box">
                        <strong>✅ Example of a STRONG password:</strong><br/>
                        MyBaby2025!@Safe#<br/><br/>
                        <strong>❌ WEAK passwords to avoid:</strong><br/>
                        password123, YourName2025, BabyDueDate
                    </div>
                </div>
            </div>

            <!-- Two-Factor Authentication -->
            <div class="tip-card">
                <span class="tip-icon">📱</span>
                <h3>Enable Two-Factor Authentication (2FA)</h3>
                <div class="tip-content">
                    <p><strong>Add an extra layer of protection!</strong></p>
                    <ul class="tip-list">
                        <li>Turn on 2FA for this website and all important accounts</li>
                        <li>Use an authenticator app (Google Authenticator, Microsoft Authenticator, Authy)</li>
                        <li>Avoid SMS codes if possible (they can be intercepted)</li>
                        <li>Keep backup codes in a safe, secure place</li>
                        <li>Never share your 2FA codes with anyone</li>
                    </ul>
                    <div class="highlight-box">
                        💡 <strong>How it works:</strong> Even if someone steals your password, 
                        they still need access to your phone to get into your account!
                    </div>
                </div>
            </div>

            <!-- Email Safety -->
            <div class="tip-card">
                <span class="tip-icon">📧</span>
                <h3>Recognize Phishing Emails</h3>
                <div class="tip-content">
                    <p><strong>Don't fall for fake emails and scams!</strong></p>
                    <ul class="tip-list">
                        <li>Check the sender's email address carefully</li>
                        <li>Never click suspicious links or download unexpected attachments</li>
                        <li>We will NEVER ask for your password via email</li>
                        <li>Hover over links to see the real destination URL</li>
                        <li>Be wary of urgent messages that create panic or pressure</li>
                    </ul>
                    <div class="highlight-box">
                        🚨 <strong>Red flags to watch for:</strong><br/>
                        • Spelling and grammar errors<br/>
                        • Urgent threats ("Your account will be closed!")<br/>
                        • Requests for passwords or personal info<br/>
                        • Generic greetings like "Dear User" or "Dear Customer"<br/>
                        • Too-good-to-be-true offers
                    </div>
                </div>
            </div>

            <!-- Public WiFi -->
            <div class="tip-card">
                <span class="tip-icon">📶</span>
                <h3>Be Careful on Public WiFi</h3>
                <div class="tip-content">
                    <p><strong>Public networks are NOT secure!</strong></p>
                    <ul class="tip-list">
                        <li>Avoid accessing medical websites or apps on public WiFi</li>
                        <li>Use your phone's mobile data instead when possible</li>
                        <li>Consider using a VPN (Virtual Private Network) for protection</li>
                        <li>Turn off automatic WiFi connections on your devices</li>
                        <li>Never enter passwords or view sensitive info on public networks</li>
                    </ul>
                    <div class="highlight-box">
                        💡 <strong>Best practice:</strong> Wait until you're on a secure home or work 
                        network before checking your pregnancy app, medical records, or making purchases!
                    </div>
                </div>
            </div>

            <!-- Personal Information -->
            <div class="tip-card">
                <span class="tip-icon">🙊</span>
                <h3>Protect Your Personal Information</h3>
                <div class="tip-content">
                    <p><strong>Think twice before you share online!</strong></p>
                    <ul class="tip-list">
                        <li>Don't post your exact due date publicly on social media</li>
                        <li>Avoid sharing ultrasound photos with personal details visible</li>
                        <li>Be cautious about sharing your hospital or doctor's name online</li>
                        <li>Never announce when you're home alone</li>
                        <li>Review and update privacy settings on all social media regularly</li>
                    </ul>
                    <div class="highlight-box">
                        ⚠️ <strong>Remember:</strong> Information shared online can be used by hackers 
                        to answer security questions, steal your identity, or target you with scams!
                    </div>
                </div>
            </div>

            <!-- Device Security -->
            <div class="tip-card">
                <span class="tip-icon">💻</span>
                <h3>Keep Your Devices Secure</h3>
                <div class="tip-content">
                    <p><strong>Protect all your phones, tablets, and computers!</strong></p>
                    <ul class="tip-list">
                        <li>Install security updates immediately (they fix vulnerabilities)</li>
                        <li>Use strong screen locks and biometrics (fingerprint, face ID)</li>
                        <li>Install reputable antivirus software on your computer</li>
                        <li>Only download apps from official app stores</li>
                        <li>Review app permissions regularly and remove unnecessary access</li>
                    </ul>
                    <div class="highlight-box">
                        💡 <strong>Pro tip:</strong> Enable "Find My Device" on all your devices 
                        so you can locate, lock, or erase them if they're lost or stolen!
                    </div>
                </div>
            </div>

            <!-- Online Shopping -->
            <div class="tip-card">
                <span class="tip-icon">🛒</span>
                <h3>Shop Safely for Baby Items</h3>
                <div class="tip-content">
                    <p><strong>Protect your payment information!</strong></p>
                    <ul class="tip-list">
                        <li>Only shop on secure websites (look for "https://" and padlock icon)</li>
                        <li>Use credit cards instead of debit cards for better fraud protection</li>
                        <li>Consider using PayPal or virtual credit card numbers</li>
                        <li>Never save payment info on unfamiliar websites</li>
                        <li>Check your bank statements regularly for unauthorized charges</li>
                    </ul>
                    <div class="highlight-box">
                        🚨 <strong>Warning:</strong> Be extra cautious with baby registry scams 
                        and fake discount offers targeting pregnant women!
                    </div>
                </div>
            </div>

            <!-- Social Media -->
            <div class="tip-card">
                <span class="tip-icon">📱</span>
                <h3>Social Media Safety</h3>
                <div class="tip-content">
                    <p><strong>Be smart about what you share!</strong></p>
                    <ul class="tip-list">
                        <li>Set your profiles to "Friends Only" or "Private"</li>
                        <li>Be selective about who you accept as friends/followers</li>
                        <li>Don't share real-time location information</li>
                        <li>Avoid pregnancy-related quiz apps that harvest data</li>
                        <li>Think before posting belly photos with identifying background details</li>
                    </ul>
                    <div class="highlight-box">
                        💡 <strong>Tip:</strong> Create a private group for close family and friends 
                        to share pregnancy updates instead of posting publicly!
                    </div>
                </div>
            </div>
        </div>

        <!-- Warning Section -->
        <div class="warning-section">
            <h3>🚨 Common Pregnancy-Related Scams to Avoid</h3>
            <ul>
                <li><strong>Free Baby Boxes/Products:</strong> Emails promising free baby items in exchange for personal information</li>
                <li><strong>Fake Grants:</strong> Messages claiming you qualify for pregnancy grants or government benefits</li>
                <li><strong>Medical Insurance Scams:</strong> Calls about pregnancy coverage requiring immediate payment</li>
                <li><strong>Fake Ultrasound Services:</strong> Websites offering "early gender reveals" that steal credit card info</li>
                <li><strong>Baby Registry Scams:</strong> Fake purchase notifications asking you to "verify" payment details</li>
                <li><strong>Malicious Pregnancy Apps:</strong> Fake tracking apps that steal personal data</li>
            </ul>
        </div>

        <!-- Do's and Don'ts -->
        <div class="do-dont-section">
            <div class="do-box">
                <h4>✅ DO THESE THINGS</h4>
                <ul>
                    <li>Log out after each session, especially on shared devices</li>
                    <li>Review your account activity regularly</li>
                    <li>Use a unique, strong password for this site</li>
                    <li>Clear your browser history on public computers</li>
                    <li>Back up important pregnancy documents and photos</li>
                    <li>Keep your contact information updated</li>
                    <li>Trust your instincts - if something feels wrong, it probably is</li>
                </ul>
            </div>
            <div class="dont-box">
                <h4>❌ DON'T DO THESE THINGS</h4>
                <ul>
                    <li>Share your password with anyone (even family members)</li>
                    <li>Use the same password on multiple websites</li>
                    <li>Click links in unexpected or suspicious emails</li>
                    <li>Save passwords in your browser on shared computers</li>
                    <li>Ignore security warnings from your browser</li>
                    <li>Post medical test results or documents with personal details online</li>
                    <li>Connect to unknown or unsecured WiFi networks</li>
                </ul>
            </div>
        </div>

        <!-- Security Checklist -->
        <div class="checklist">
            <h3>🎯 Your Personal Security Checklist</h3>
            <p>Take a few minutes to complete these important security steps:</p>
            
            <div class="checklist-item">
                <input type="checkbox" id="check1" />
                <label for="check1"><strong>Password:</strong> I've created a strong, unique password for this website (12+ characters with mixed types)</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check2" />
                <label for="check2"><strong>Two-Factor:</strong> I've enabled two-factor authentication on this account</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check3" />
                <label for="check3"><strong>Email Security:</strong> I've secured my email account with a strong password and 2FA</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check4" />
                <label for="check4"><strong>Social Media:</strong> I've reviewed my social media privacy settings</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check5" />
                <label for="check5"><strong>Device Updates:</strong> All my devices have the latest security updates installed</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check6" />
                <label for="check6"><strong>Screen Locks:</strong> All my devices are protected with screen locks/biometrics</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check7" />
                <label for="check7"><strong>App Permissions:</strong> I've reviewed and limited app permissions on my phone</label>
            </div>
            <div class="checklist-item">
                <input type="checkbox" id="check8" />
                <label for="check8"><strong>Backup Plan:</strong> I know what to do if my account is compromised</label>
            </div>
        </div>
    </div>
</asp:Content>