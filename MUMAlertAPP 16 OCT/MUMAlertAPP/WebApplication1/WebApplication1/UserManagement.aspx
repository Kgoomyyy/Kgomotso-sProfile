<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="UserManagement.aspx.cs" Inherits="WebApplication1.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="user-management.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <section class="page-header">
        <div class="header-content">
            <h1><i class="fas fa-users-cog"></i> User Management</h1>
            <p>Manage user accounts, profiles, and permissions</p>
        </div>
        <div class="header-actions">
            <button type="button" class="btn-primary" onclick="showAddUserModal()">
                <i class="fas fa-plus"></i> Add New User
            </button>
        </div>
    </section>

    <section class="search-section">
        <div class="search-container">
            <div class="search-box">
                <i class="fas fa-search"></i>
                <asp:TextBox ID="txtSearch" Width="350" runat="server" placeholder="Search by name, email, or ID number..." CssClass="search-input"></asp:TextBox>
            </div>
            <div class="filter-controls">
                <asp:DropDownList ID="ddlRoleFilter" runat="server" CssClass="filter-dropdown">
                    <asp:ListItem Value="" Text="All Roles"></asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" />
            </div>
        </div>
    </section>

    <section class="users-grid-section">
        <div class="grid-header">
            <h2>User Accounts</h2>
            <div class="grid-actions">
                <span class="result-count">Showing <asp:Label ID="lblResultCount" runat="server" Text="0"></asp:Label> users</span>
            </div>
        </div>
       
        <div class="users-grid-container">
            <asp:GridView ID="gvUsers" runat="server"
    AutoGenerateColumns="False"
    CssClass="users-grid"
    OnRowCommand="gvUsers_RowCommand"
    OnRowEditing="gvUsers_RowEditing"
    OnRowCancelingEdit="gvUsers_RowCancelingEdit"
    OnRowUpdating="gvUsers_RowUpdating"
    DataKeyNames="UserID">
    <Columns>
        <asp:BoundField DataField="UserID" HeaderText="ID" ItemStyle-CssClass="id-column" ReadOnly="true" />

        <asp:TemplateField HeaderText="First Name">
            <ItemTemplate>
                <%# Eval("FirstName") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditFirstName" runat="server" Text='<%# Bind("FirstName") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Last Name">
            <ItemTemplate>
                <%# Eval("LastName") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditLastName" runat="server" Text='<%# Bind("LastName") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Phone">
    <ItemTemplate>
        <%# Eval("CellphoneNumber") %>
    </ItemTemplate>
    <EditItemTemplate>
        <asp:TextBox ID="txtEditPhone" runat="server" Text='<%# Bind("CellphoneNumber") %>' />
    </EditItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Location">
    <ItemTemplate>
        <%# Eval("Location") %>
    </ItemTemplate>
    <EditItemTemplate>
        <asp:TextBox ID="txtEditLocation" runat="server" Text='<%# Bind("Location") %>' />
    </EditItemTemplate>
</asp:TemplateField>

        

        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-action btn-edit" ToolTip="Edit User">
                    <i class="fas fa-edit"></i>
                </asp:LinkButton>
                </ItemTemplate>
            <EditItemTemplate>
                <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn-action btn-save" ToolTip="Save Changes">
                    <i class="fas fa-save"></i>
                </asp:LinkButton>
                <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-action btn-cancel" ToolTip="Cancel Edit">
                    <i class="fas fa-times"></i>
                </asp:LinkButton>
            </EditItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
        </div>
    </section>

    <div id="userModal" class="modal-overlay" style="display: none;">
        <div class="modal-container">
            <div class="modal-header">
                <h3 id="modalTitle">Add New User</h3>
                <button type="button" class="modal-close" onclick="closeUserModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
           
            <div class="modal-content">
                <asp:UpdatePanel ID="upUserModal" runat="server">
                    <ContentTemplate>
                        <asp:HiddenField ID="hfUserID" runat="server" />
                       
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="txtFirstName">First Name *</label>
                                <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-input" placeholder="Enter first name"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvFirstName" runat="server"
                                    ControlToValidate="txtFirstName"
                                    ErrorMessage="First name is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="txtLastName">Last Name *</label>
                                <asp:TextBox ID="txtLastName" runat="server" CssClass="form-input" placeholder="Enter last name"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvLastName" runat="server"
                                    ControlToValidate="txtLastName"
                                    ErrorMessage="Last name is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="txtIDNumber">ID Number *</label>
                                <asp:TextBox ID="txtIDNumber" runat="server" CssClass="form-input" placeholder="Enter ID number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvIDNumber" runat="server"
                                    ControlToValidate="txtIDNumber"
                                    ErrorMessage="ID number is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="txtEmail">Email Address *</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="Enter email address" TextMode="Email"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                    ControlToValidate="txtEmail"
                                    ErrorMessage="Email is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="txtCellphone">Cellphone Number *</label>
                                <asp:TextBox ID="txtCellphone" runat="server" CssClass="form-input" placeholder="Enter cellphone number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCellphone" runat="server"
                                    ControlToValidate="txtCellphone"
                                    ErrorMessage="Cellphone number is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="txtPassword">Password *</label>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" placeholder="Enter password" TextMode="Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="Password is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>

                            <div class="form-group">
                                <label for="txtConfirmPassword">Confirm Password *</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-input" placeholder="Confirm password" TextMode="Password"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="Please Confirm your password"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match"></asp:CompareValidator>
                            </div>
                           
                            <div class="form-group">
                                <label for="txtLocation">Location *</label>
                                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-input" placeholder="Enter location"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvLocation" runat="server"
                                    ControlToValidate="txtLocation"
                                    ErrorMessage="Location is required"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                           
                            <div class="form-group">
                                <label for="ddlRole">Role *</label>
                                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="" Text="Select Role"></asp:ListItem>
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvRole" runat="server"
                                    ControlToValidate="ddlRole"
                                    ErrorMessage="Please select a role"
                                    CssClass="error-message"
                                    ValidationGroup="UserForm" />
                            </div>
                        </div>
                       
                        <div class="modal-actions">
                            <asp:Button ID="btnSaveUser" runat="server" Onclick="btnSaveUser_Click"
                                Text="Save User"
                                CssClass="btn-primary"
                               
                                ValidationGroup="UserForm" />
                            <button type="button" class="btn-secondary" onclick="closeUserModal()">Cancel</button>
                        </div>
                       
                        <asp:Label ID="lblMessage" runat="server" CssClass="message-label" Visible="false"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>
  
    <footer class="main-footer">
        <div>
            &copy; 2025 MumAlert. All rights reserved. | Empowering mothers, nurturing communities.
        </div>
    </footer>

    <script>
        function showAddUserModal() {
            document.getElementById('userModal').style.display = 'flex';
            document.getElementById('modalTitle').innerText = 'Add New User';
            // Clear form fields
            clearUserForm();
        }
       
        function showEditUserModal(userID) {
            document.getElementById('userModal').style.display = 'flex';
            document.getElementById('modalTitle').innerText = 'Edit User';
            // Trigger server-side method to load user data
            __doPostBack('gvUsers', 'EditUser$' + userID);
        }
       
        function closeUserModal() {
            document.getElementById('userModal').style.display = 'none';
            // Clear form fields after closing
            var form = document.querySelector('form');
            if (form) {
                form.reset();
            }
            // Clear validation messages
            if (typeof Page_Validators !== "undefined") {
                for (var i = 0; i < Page_Validators.length; i++) {
                    Page_Validators[i].style.visibility = 'hidden';
                }
            }
        }

        // Close modal when clicking outside
        document.getElementById('userModal').addEventListener('click', function (e) {
            if (e.target === this) {
                closeUserModal();
            }
        });
    </script>
</asp:Content>