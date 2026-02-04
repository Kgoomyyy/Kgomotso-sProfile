<%@ Page Title="My Downloads" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="Downloads.aspx.cs" Inherits="WebApplication1.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="TrimesterStyles.css" rel="stylesheet" />
    <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="PregWomanDashstylesheet.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="downloads-container">
        <h2>My Downloads</h2>
        <asp:Repeater ID="rptDownloads" runat="server">
            <HeaderTemplate>
                <table class="downloads-table">
                    <tr>
                        <th>File Name</th>
                        <th>Trimester</th>
                        <th>Date</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><a href='<%# Eval("FilePath") %>'><%# Eval("FileName") %></a></td>
                    <td><%# Eval("Trimester") %></td>
                    <td><%# String.Format("{0:dd MMM yyyy, HH:mm}", Eval("DownloadDate")) %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate></table></FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
