<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplication1.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - MumAlert</title>
    <link href="Login.css" rel="stylesheet" />
    <script type="text/javascript">
        function showSuccessPopup() {
            if (confirm("Registration successful! Click OK to go to the login page.")) {
                window.location.href = 'Login.aspx';
            }
        }
    </script>
   <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_API_KEY&libraries=places&callback=initAutocomplete" async defer></script>
</head>
<body>
   <%-- <div class="floating-circle circle1"></div>
    <div class="floating-circle circle2"></div>
    <div class="floating-circle circle3"></div>--%>

    <form id="form1" runat="server">
        <div class="register-wrapper">
            <div class="form-container">
                <h2>Create Your Account</h2>
                <div class="form-grid">

                    <!-- First Name -->
                    <div class="form-group">
                        <label for="txtFirstName">First Name <span class="required">*</span></label>
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName"
                            ErrorMessage="First name is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Last Name -->
                    <div class="form-group">
                        <label for="txtLastName">Last Name <span class="required">*</span></label>
                        <asp:TextBox ID="txtLastName" runat="server" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName"
                            ErrorMessage="Last name is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- ID Number -->
                    <div class="form-group">
                        <label for="txtIDNumber">ID Number <span class="required">*</span></label>
                        <asp:TextBox ID="txtIDNumber" runat="server" CssClass="input-field" MaxLength="13" />
                        <asp:RequiredFieldValidator ID="rfvID" runat="server" ControlToValidate="txtIDNumber"
                            ErrorMessage="ID number is required" ForeColor="Red" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revID" runat="server" ControlToValidate="txtIDNumber"
                            ValidationExpression="^\d{13}$" ErrorMessage="ID must be 13 digits" ForeColor="Red" Display="Dynamic" />
                        
                    </div>

                    <!-- Email -->
                    <div class="form-group">
                        <label for="txtEmail">Email <span class="required">*</span></label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Invalid email format" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Cellphone -->
                    <div class="form-group">
                        <label for="txtCellphone">Cellphone Number <span class="required">*</span></label>
                        <asp:TextBox ID="txtCellphone" runat="server" CssClass="input-field" MaxLength="10" />
                        <asp:RequiredFieldValidator ID="rfvCell" runat="server" ControlToValidate="txtCellphone"
                            ErrorMessage="Cellphone is required" ForeColor="Red" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revCell" runat="server" ControlToValidate="txtCellphone"
                            ValidationExpression="^\d{10}$" ErrorMessage="Cellphone must be 10 digits" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Location -->
                    <div class="form-group">
                        <label for="txtLocation">Location <span class="required">*</span></label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="input-field" />
                        
                        <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="txtLocation"
                            ErrorMessage="Location is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Password -->
                    <div class="form-group">
                        <label for="txtPassword">Password <span class="required">*</span></label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                            ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Confirm Password -->
                    <div class="form-group">
                        <label for="txtConfirmPassword">Confirm Password <span class="required">*</span></label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Confirm your password" ForeColor="Red" Display="Dynamic" />
                        <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword"
                            ControlToCompare="txtPassword" ErrorMessage="Passwords do not match" ForeColor="Red" Display="Dynamic" />
                    </div>

                    <!-- Role -->
                    <div class="form-group">
                        <label for="ddlRole">Select Role <span class="required">*</span></label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="input-field" />
                        <asp:RequiredFieldValidator ID="rfvRole" runat="server" ControlToValidate="ddlRole"
                            InitialValue="0" ErrorMessage="Role is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" />
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" DisplayMode="BulletList" />
                <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>

                <div class="login-prompt">
                    Already have an account?
                    <a href="Login.aspx">Click to Login</a>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function validateSAID(sender, args) {
            var id = args.Value;
            if (!/^\d{13}$/.test(id)) {
                args.IsValid = false;
                return;
            }

            var dob = id.substring(0, 6);
            var year = parseInt(dob.substring(0, 2), 10);
            var month = parseInt(dob.substring(2, 4), 10);
            var day = parseInt(dob.substring(4, 6), 10);

            var fullYear = (year > 50 ? 1900 + year : 2000 + year);
            var date = new Date(fullYear, month - 1, day);

            if (date.getFullYear() !== fullYear || date.getMonth() !== (month - 1) || date.getDate() !== day) {
                args.IsValid = false;
                return;
            }

            args.IsValid = luhnCheck(id);
        }

        function luhnCheck(id) {
            var sum = 0;
            var alternate = false;
            for (var i = id.length - 1; i >= 0; i--) {
                var digit = parseInt(id.charAt(i), 10);
                if (alternate) {
                    digit *= 2;
                    if (digit > 9) digit -= 9;
                }
                sum += digit;
                alternate = !alternate;
            }
            return (sum % 10 === 0);
        }
        //API


    </script>
   
</body>
</html>
