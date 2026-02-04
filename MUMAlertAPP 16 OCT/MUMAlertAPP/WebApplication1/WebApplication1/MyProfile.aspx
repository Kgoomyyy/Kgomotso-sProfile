<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="WebApplication1.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="MyProfileStyles.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-header">
        <div class="profile-avatar" onclick="document.getElementById('avatarUpload').click()">
            <i class="fas fa-user" id="avatarIcon"></i>
            <input type="file" id="avatarUpload" accept="image/*" onchange="handleAvatarUpload(event)">
        </div>
        <h2 style="color: #004d40; margin-bottom: 0.5rem;" id="profileName" runat="server"></h2>
        <p style="color: #666; margin: 0;" id="profileTitle">Expecting Mother</p>
    </div>

    <!-- Profile Content -->
    <div class="profile-content">

        <!-- Personal Information -->
        <div class="profile-section">
            <h3>
                <i class="fas fa-user-circle"></i>
                Personal Information
            </h3>

            <div class="form-group">
                <label for="firstName">First Name</label>
                <asp:TextBox ID="txtFirstName" runat="server" placeholder="Sarah"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="lastName">Last Name</label>
                <asp:TextBox ID="txtLastName" runat="server" placeholder="Johnson"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="bloodType">Blood Type</label>
                <select id="bloodType">
                    <option value="">Select Blood Type</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                    <option value="O+" selected>O+</option>
                    <option value="O-">O-</option>
                </select>
            </div>
        </div>

        <!-- Pregnancy Information -->
        <div class="profile-section">
            <h3>
                <i class="fas fa-baby"></i>
                Pregnancy Information
            </h3>

            <div class="form-group">
                <label for="dueDate">Start Date</label>
                <asp:TextBox ID="txtStartDate" TextMode="Date" CssClass="datePicker" runat="server" />
            </div>

            <div class="form-group">
                <label for="ddlStage">Pregnancy Stage</label>
                <asp:DropDownList ID="ddlStage" runat="server">
                    <asp:ListItem Value="">Select Stage</asp:ListItem>
                    <asp:ListItem Value="First Trimester">First Trimester</asp:ListItem>
                    <asp:ListItem Value="Second Trimester">Second Trimester</asp:ListItem>
                    <asp:ListItem Value="Third Trimester">Third Trimester</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label for="txtWeeks">Pregnancy Week(s)</label>
                <asp:TextBox ID="txtWeeks" runat="server" TextMode="Number" Min="0" Max="40"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtMedicalHistory">Medical History</label>
                <asp:TextBox ID="txtMedicalHistory" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
            </div>
        </div>
    </div>

    <!-- Next Button -->
    <div class="save-section">
        <asp:Button ID="btnNext" CssClass="next-btn" runat="server" Text="Next" OnClick="btnNext_Click1" />
        <p style="color: #666; margin-top: 1rem; font-size: 0.9rem;">
            Your information is securely encrypted and stored privately
        </p>
    </div>

    <script>
        function handleAvatarUpload(event) {
            const file = event.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    const avatarIcon = document.getElementById('avatarIcon');
                    avatarIcon.innerHTML = `<img src="${e.target.result}" style="width: 100%; height: 100%; border-radius: 50%; object-fit: cover;">`;
                };
                reader.readAsDataURL(file);
            }
        }
    </script>
</asp:Content>
