<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="NextOfKin.aspx.cs" Inherits="WebApplication1.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="MyProfileStyles.css" rel="stylesheet" />
    <link href="UserDashStyles.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
    <!-- Progress Bar -->
    <asp:Panel ID="pnlProgress" CssClass="progress-container" runat="server">
        <div class="progress-bar">
            <div class="progress-step completed">
                <div class="step-circle">
                    <i class="fas fa-user"></i>
                </div>
                <asp:Label ID="lblPersonalInfo" runat="server" Text="Personal Info"></asp:Label>
            </div>
            <div class="progress-line completed"></div>
            <div class="progress-step active">
                <div class="step-circle">
                    <i class="fas fa-users"></i>
                </div>
                <asp:Label ID="lblEmergencyContactStep" runat="server" Text="Emergency Contact"></asp:Label>
            </div>
        </div>
    </asp:Panel>

    <!-- Header -->
    <asp:Panel ID="pnlHeader" CssClass="profile-header" runat="server">
        <div class="emergency-icon">
            <i class="fas fa-heart" id="emergencyIcon"></i>
        </div>
        <asp:Label ID="lblHeaderTitle" runat="server" Text="Emergency Contact Information" 
                   Style="color:#004d40; margin-bottom:0.5rem;" Font-Size="X-Large"></asp:Label>
        <br />
        <asp:Label ID="lblHeaderDesc" runat="server" 
                   Text="Add your trusted emergency contacts for peace of mind" 
                   Style="color:#666; margin:0;"></asp:Label>
    </asp:Panel>

    <!-- Content -->
    <asp:Panel ID="pnlContent" CssClass="profile-content" runat="server">

        <!-- Primary Contact -->
        <asp:Panel ID="pnlPrimary" CssClass="profile-section" runat="server">
            <h3><i class="fas fa-user-shield"></i> Primary Emergency Contact</h3>

            <div class="form-group">
                <asp:Label ID="lblEmergencyFirstName" AssociatedControlID="txtEmergencyFirstName" runat="server" Text="First Name *"></asp:Label>
                <asp:TextBox ID="txtEmergencyFirstName" runat="server" CssClass="form-control" placeholder="John"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblEmergencyLastName" AssociatedControlID="txtEmergencyLastName" runat="server" Text="Last Name *"></asp:Label>
                <asp:TextBox ID="txtEmergencyLastName" runat="server" CssClass="form-control" placeholder="Doe"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblRelationship" AssociatedControlID="ddlRelationship" runat="server" Text="Relationship *"></asp:Label>
                <asp:DropDownList ID="ddlRelationship" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">Select Relationship</asp:ListItem>
                    <asp:ListItem>Spouse</asp:ListItem>
                    <asp:ListItem>Partner</asp:ListItem>
                    <asp:ListItem>Mother</asp:ListItem>
                    <asp:ListItem>Father</asp:ListItem>
                    <asp:ListItem>Sister</asp:ListItem>
                    <asp:ListItem>Brother</asp:ListItem>
                    <asp:ListItem>Friend</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <asp:Label ID="lblEmergencyPhone" AssociatedControlID="txtEmergencyPhone" runat="server" Text="Phone Number *"></asp:Label>
                <asp:TextBox ID="txtEmergencyPhone" runat="server" CssClass="form-control" TextMode="Phone" placeholder="+27 82 123 4567"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblEmergencyEmail" AssociatedControlID="txtEmergencyEmail" runat="server" Text="Email Address"></asp:Label>
                <asp:TextBox ID="txtEmergencyEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="john.doe@email.com"></asp:TextBox>
            </div>

            <div class="form-group">
                 <asp:Label ID="lblAddress" AssociatedControlID="txtAdd" runat="server" Text="Address"></asp:Label>
                 <asp:TextBox ID="txtAdd" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
        </asp:Panel>

        <!-- Secondary Contact -->
        <asp:Panel ID="pnlSecondary" CssClass="profile-section" runat="server">
            <h3>
                <i class="fas fa-user-plus"></i> Secondary Emergency Contact 
                <small style="font-weight:normal; color:#666;">(Optional)</small>
            </h3>

            <div class="form-group">
                <asp:Label ID="lblSecondaryFirstName" AssociatedControlID="txtSecondaryFirstName" runat="server" Text="First Name"></asp:Label>
                <asp:TextBox ID="txtSecondaryFirstName" runat="server" CssClass="form-control" placeholder="Jane"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblSecondaryLastName" AssociatedControlID="txtSecondaryLastName" runat="server" Text="Last Name"></asp:Label>
                <asp:TextBox ID="txtSecondaryLastName" runat="server" CssClass="form-control" placeholder="Smith"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblSecondaryRelationship" AssociatedControlID="ddlSecondaryRelationship" runat="server" Text="Relationship"></asp:Label>
                <asp:DropDownList ID="ddlSecondaryRelationship" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">Select Relationship</asp:ListItem>
                    <asp:ListItem>Spouse</asp:ListItem>
                    <asp:ListItem>Partner</asp:ListItem>
                    <asp:ListItem>Mother</asp:ListItem>
                    <asp:ListItem>Father</asp:ListItem>
                    <asp:ListItem>Sister</asp:ListItem>
                    <asp:ListItem>Brother</asp:ListItem>
                    <asp:ListItem>Friend</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <asp:Label ID="lblSecondaryPhone" AssociatedControlID="txtSecondaryPhone" runat="server" Text="Phone Number"></asp:Label>
                <asp:TextBox ID="txtSecondaryPhone" runat="server" CssClass="form-control" TextMode="Phone" placeholder="+27 82 987 6543"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblSecondaryEmail" AssociatedControlID="txtSecondaryEmail" runat="server" Text="Email Address"></asp:Label>
                <asp:TextBox ID="txtSecondaryEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="jane.smith@email.com"></asp:TextBox>
            </div>
             <div class="form-group">
                     <asp:Label ID="lblAddr" AssociatedControlID="txtAddr" runat="server" Text="Address"></asp:Label>
                     <asp:TextBox ID="txtAddr" runat="server" CssClass="form-control"></asp:TextBox>
             </div>
        </asp:Panel>

    </asp:Panel>

    <!-- Special Instructions -->
    <asp:Panel ID="pnlInstructions" CssClass="profile-section full-width" runat="server">
        <h3><i class="fas fa-clipboard-list"></i> Special Instructions</h3>
        <div class="form-group">
            <asp:Label ID="lblSpecialInstructions" AssociatedControlID="txtSpecialInstructions" runat="server" 
                       Text="Medical Allergies or Special Instructions"></asp:Label>
            <asp:TextBox ID="txtSpecialInstructions" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" 
                         placeholder="Please provide any allergies, medical conditions, or special instructions..."></asp:TextBox>
        </div>
    </asp:Panel>

    <!-- Save Section -->
    <asp:Panel ID="pnlSave" CssClass="save-section" runat="server">
        <div class="button-group">
            <asp:Button ID="btnBack" CssClass="back-btn" runat="server" Text="← Back" Onclick="btnBack_Click"/>
            <asp:Button ID="btnSaveContacts" CssClass="save-btn" runat="server" Text="Save Profile" OnClick="btnSaveContacts_Click" />
        </div>
        <asp:Label ID="lblNote" runat="server" Text="Your emergency contact information is securely encrypted and only accessible to authorized medical personnel" 
                   Style="color:#666; margin-top:1rem; font-size:0.9rem;" />
    </asp:Panel>


<!-- Success Modal -->
    <div id="successModal" class="modal" style="display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
        <div class="modal-content" style="background-color: #fff; margin: 15% auto; padding: 2rem; border-radius: 12px; width: 90%; max-width: 400px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); text-align: center; animation: slideDown 0.4s ease;">
            <div style="width: 70px; height: 70px; background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%); border-radius: 50%; margin: 0 auto 1.5rem; display: flex; align-items: center; justify-content: center; animation: scaleIn 0.5s ease;">
                <i class="fas fa-check" style="font-size: 2.5rem; color: white;"></i>
            </div>
            
            <h2 style="color: #333; margin: 0 0 2rem 0; font-size: 1.5rem; font-weight: 600;">Profile Saved Successfully</h2>
            
            <input type="button" value="Okay" onclick="window.location.href='PregDashboard.aspx';" style="
                background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
                color: white;
                padding: 0.9rem 2.5rem;
                border: none;
                border-radius: 8px;
                font-size: 1.1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
                min-width: 120px;" />
        </div>
    </div>

    <style>
        @keyframes slideDown {
            from {
                transform: translateY(-50px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
        
        @keyframes scaleIn {
            from {
                transform: scale(0);
            }
            to {
                transform: scale(1);
            }
        }
        
        #successModal input[type="button"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(76, 175, 80, 0.4);
            background: linear-gradient(135deg, #45a049 0%, #3d8b40 100%);
        }
        
        #successModal input[type="button"]:active {
            transform: translateY(0);
        }
    </style>

    <script type="text/javascript">
        function showSuccessModal() {
            document.getElementById('successModal').style.display = 'block';
            return false;
        }
    </script>

</asp:Content>