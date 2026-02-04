<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="WebApplication1.ForgotPassword" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password - MumAlert</title>
    <link href="Login.css" rel="stylesheet" />
</head>
<body>
    <div class="floating-circle circle1"></div>
    <div class="floating-circle circle2"></div>
    <div class="floating-circle circle3"></div>
    
    <form id="form1" runat="server">
        <div class="login-wrapper">
            <div class="login-card">
                <h2>Reset Password</h2>
                
                <asp:MultiView ID="mvForgotPassword" runat="server" ActiveViewIndex="0">
                    
                    <!-- Step 1: Enter Email -->
                    <asp:View ID="vwEnterEmail" runat="server">
                        <div class="login-form">
                            <p style="text-align: center; margin-bottom: 20px; color: #666; font-size: 14px;">
                                Enter your email address and we'll help you reset your password.
                            </p>
                            
                            <asp:Label Text="Email Address:" runat="server" AssociatedControlID="txtEmail" CssClass="login-label" />
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" TextMode="Email" placeholder="Enter your email address" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                                ErrorMessage="Email is required" CssClass="message" Display="Dynamic" ValidationGroup="EmailGroup" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                                ErrorMessage="Please enter a valid email address" CssClass="message" Display="Dynamic" ValidationGroup="EmailGroup" />
                            
                            <asp:Button ID="btnSendReset" runat="server" Text="Send Reset Code" CssClass="btn" 
                                ValidationGroup="EmailGroup" />
                            
                            <asp:Label ID="lblEmailMessage" runat="server" CssClass="message" />
                            
                            <div class="signup-prompt">
                                Remember your password? <a href="Login.aspx">Back to Login</a>
                            </div>
                        </div>
                    </asp:View>
                    
                    <!-- Step 2: Enter Reset Code and New Password -->
                    <asp:View ID="vwResetPassword" runat="server">
                        <div class="login-form">
                            <p style="text-align: center; margin-bottom: 20px; color: #666; font-size: 14px;">
                                Enter the reset code sent to your email and your new password.
                            </p>
                            
                            <asp:Label Text="Reset Code:" runat="server" AssociatedControlID="txtResetCode" CssClass="login-label" />
                            <asp:TextBox ID="txtResetCode" runat="server" CssClass="input-field" placeholder="Enter 6-digit code" MaxLength="6" />
                            <asp:RequiredFieldValidator ID="rfvResetCode" runat="server" ControlToValidate="txtResetCode" 
                                ErrorMessage="Reset code is required" CssClass="message" Display="Dynamic" ValidationGroup="ResetGroup" />
                            
                            <asp:Label Text="New Password:" runat="server" AssociatedControlID="txtNewPassword" CssClass="login-label" />
                            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="input-field" placeholder="Enter new password" />
                            <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" 
                                ErrorMessage="New password is required" CssClass="message" Display="Dynamic" ValidationGroup="ResetGroup" />
                            <asp:RegularExpressionValidator ID="revNewPassword" runat="server" ControlToValidate="txtNewPassword"
                                ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$"
                                ErrorMessage="Password must be at least 8 characters with uppercase, lowercase, and number" 
                                CssClass="message" Display="Dynamic" ValidationGroup="ResetGroup" />
                            
                            <asp:Label Text="Confirm Password:" runat="server" AssociatedControlID="txtConfirmPassword" CssClass="login-label" />
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input-field" placeholder="Confirm new password" />
                            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" 
                                ErrorMessage="Please confirm your password" CssClass="message" Display="Dynamic" ValidationGroup="ResetGroup" />
                            <asp:CompareValidator ID="cvPasswords" runat="server" ControlToValidate="txtConfirmPassword" 
                                ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" CssClass="message" Display="Dynamic" ValidationGroup="ResetGroup" />
                            
                            <asp:Button ID="btnResetPassword" runat="server" Text="Reset Password" CssClass="btn" 
                                 ValidationGroup="ResetGroup" />
                            
                            <asp:Label ID="lblResetMessage" runat="server" CssClass="message" />
                            
                            <div style="text-align: center; margin-top: 15px;">
                                <asp:LinkButton ID="lnkResendCode" runat="server" Text="Resend Code" 
                                     CssClass="forgot-password" style="font-size: 13px; color: #2196f3;" />
                            </div>
                            
                            <div class="signup-prompt">
                                Remember your password? <a href="Login.aspx">Back to Login</a>
                            </div>
                        </div>
                    </asp:View>
                    
                    <!-- Step 3: Success Message -->
                    <asp:View ID="vwSuccess" runat="server">
                        <div class="login-form" style="text-align: center;">
                            <div style="color: #4CAF50; font-size: 48px; margin-bottom: 20px;">✓</div>
                            <h3 style="color: #4CAF50; margin-bottom: 15px;">Password Reset Successfully!</h3>
                            <p style="color: #666; margin-bottom: 30px;">
                                Your password has been updated successfully. You can now login with your new password.
                            </p>
                            
                            <a href="Login.aspx" class="btn" style="text-decoration: none; display: inline-block;">
                                Go to Login
                            </a>
                        </div>
                    </asp:View>
                    
                </asp:MultiView>
            </div>
        </div>
    </form>
</body>
</html>