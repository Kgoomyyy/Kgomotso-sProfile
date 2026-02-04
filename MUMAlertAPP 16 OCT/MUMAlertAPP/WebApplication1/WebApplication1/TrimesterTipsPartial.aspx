<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="TrimesterTipsPartial.aspx.cs" Inherits="WebApplication1.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="TrimesterStyles.css" rel="stylesheet" />
    <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="PregWomanDashstylesheet.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <div class="tips-container">
        <!-- Header Section -->
        <div class="tips-header">
            <h2>
                <div class="tips-header-icon">
                    <i class="fas fa-heartbeat"></i>
                </div>
                Health Tips for Your Journey
            </h2>
        </div>

        <!-- Tips Grid -->
        <div class="tips-grid">
            <asp:Repeater ID="rptTrimesterTips" runat="server">
                <ItemTemplate>
                    <div class="tip-card">
                        <h4>
                            <div class="tip-icon-wrapper">
                                <%# Eval("TipIcon") %>
                            </div>
                            <span><%# Eval("TipTitle") %></span>
                        </h4>
                        
                        <div class="tip-image-container">
                            <asp:Image ID="imgTip" runat="server" 
                                       ImageUrl='<%# Eval("TipImage") %>' 
                                       AlternateText="Health Tip Image" />
                        </div>
                        
                        <p class="tip-content">
                            <%# Eval("TipContent") %>
                        </p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Message Label -->
        <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
    </div>
</asp:Content>
