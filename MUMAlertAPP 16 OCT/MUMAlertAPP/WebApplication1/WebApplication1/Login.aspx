<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication1.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <title>Login - MumAlert</title>
  <link href="Login.css" rel="stylesheet" />
</head>
<body>
    <div class="floating-circle circle1"></div>
    <div class="floating-circle circle2"></div>
    <div class="floating-circle circle3"></div>
    <form id="form1" runat="server">
         <div class="login-wrapper">
            <div class="login-card">
                <h2>Login</h2>
                 <div class="login-form">
                <asp:Label Text="Email:" runat="server" AssociatedControlID="txtEmail" />
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" /><br />

                <asp:Label Text="Password:" runat="server" AssociatedControlID="txtPassword" />
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-field" /><br />
                      <div class="forgot-password"> 
                          <a href="ForgotPassword.aspx">Forgot your password?</a>
                      </div>
                     <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click1" />
               <asp:Label ID="lblMessage" runat="server" CssClass="message" />
            <div class="signup-prompt">Don't have an account? <a href="Register.aspx">Sign Up</a>
                    </div>
            </div>
        </div>
        </div>
    </form>
</body>
</html>