<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="Update Profile.aspx.cs" Inherits="WebApplication1.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="UpdateProfStyles.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="floating-circle circle1"></div>
    <div class="floating-circle circle2"></div>
    <div class="floating-circle circle3"></div>
<div class="profile-container">
        <!-- Header Section -->
        <div class="profile-header">
            <div class="profile-avatar">
                <i class="fas fa-user"></i>
            </div>
            <h1 class="page-title">
                <asp:Label ID="lblUserName" runat="server" Text="Welcome"></asp:Label>
            </h1>
            <p class="page-subtitle">Keep your information up to date</p>
        </div>

        <!-- Profile Content -->
        <div class="profile-content">
            <!-- Personal Information Section -->
            <div class="profile-section">
                <h3><i class="fas fa-user-circle"></i> Personal Information</h3>
                
                <div class="form-group readonly">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" ReadOnly="true" CssClass="readonly-field"></asp:TextBox>
                </div>
                
                <div class="form-group readonly">
                    <label>ID Number</label>
                    <asp:TextBox ID="txtIDNumber" runat="server" ReadOnly="true" CssClass="readonly-field"></asp:TextBox>
                </div>
                
                <div class="form-group readonly">
                    <label>Date of Birth</label>
                    <asp:TextBox ID="txtDateOfBirth" runat="server" ReadOnly="true" CssClass="readonly-field"></asp:TextBox>
                </div>
                
                
            </div>

            <!-- Contact Information Section -->
            <div class="profile-section">
                <h3><i class="fas fa-phone"></i> Contact Information</h3>
                
                <div class="form-group">
                    <label>Cellphone Number</label>
                    <asp:TextBox ID="txtCellphone" runat="server" TextMode="Phone" placeholder="Enter your cellphone number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCellphone" runat="server" 
                        ControlToValidate="txtCellphone" 
                        ErrorMessage="Cellphone number is required" 
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                
                <div class="form-group">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="Email address is required" 
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="Please enter a valid email address" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>
                
                <div class="form-group">
                    <label>Location</label>
                    <asp:TextBox ID="txtLocation" runat="server" placeholder="Enter your location"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvLocation" runat="server" 
                        ControlToValidate="txtLocation" 
                        ErrorMessage="Location is required" 
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
            </div>
        </div>

        <!-- Additional Information Section (Read-only) -->
        <div class="profile-section full-width">
            <h3><i class="fas fa-info-circle"></i> Additional Information</h3>
            
            <div class="profile-content">
                <div>
                    
                    <div class="form-group readonly">
                        <label>Account Status</label>
                        <asp:TextBox ID="txtAccountStatus" runat="server" ReadOnly="true" CssClass="readonly-field"></asp:TextBox>
                    </div>
                </div>
                
                <div>
                    
                    <div class="form-group readonly">
                        <label>Profile Completion</label>
                        <asp:TextBox ID="txtProfileCompletion" runat="server" ReadOnly="true" CssClass="readonly-field"></asp:TextBox>
                    </div>
                </div>
            </div>
        </div>

        <!-- Save Section -->
        <div class="save-section">
            <asp:Button ID="btnUpdate" runat="server" 
                Text="Update Profile" 
                CssClass="save-btn" OnClick="btnUpdate_Click"
                />
        </div>
    <div>
        <asp:Label ID="lblError" Forecolor="Red" runat="server" Text=""></asp:Label>
    </div>
    <div id="successModal" class="modal">
    <div class="modal-content">
        <span class="close-btn" onclick="closeModal()">&times;</span>
        <h2>Update Successful</h2>
        <p>Your profile has been updated successfully!</p>
    </div>
</div>
    
    </div>


    <script>
        function showSuccessModal() {
            document.getElementById('successModal').classList.add('active');
        }

        function closeModal() {
            document.getElementById('successModal').classList.remove('active');
        }

        // Close modal when clicking outside
        document.getElementById('successModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeModal();
            }
        });

        // Show modal if update was successful (this will be triggered from code-behind)
        <% if (Session["ProfileUpdated"] != null && (bool)Session["ProfileUpdated"]) { %>
            window.onload = function() {
                showSuccessModal();
                <% Session["ProfileUpdated"] = null; %>
            };
        <% } %>
    </script>
</asp:Content>
