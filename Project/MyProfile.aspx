<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="Project.MyProfile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Profile</title>
    <style type="text/css">
        /* Make html, body, and form fill 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Main layout table set to 100% width and height */
        .main-table {
            width: 100% !important;
            height: 100% !important;
            border-collapse: collapse;
        }

        .brand-cell {
            width: 260px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 12px 15px;
            vertical-align: middle;
        }

        .header-cell {
            border-style: double;
            background-color: #FFFFFF;
            padding: 15px 25px;
            vertical-align: middle;
        }

        .sidebar-cell {
            width: 260px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 15px;
            vertical-align: top;
        }

        .sidebar-footer {
            width: 260px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 12px 15px;
            vertical-align: middle;
        }

        .form-column {
            width: 50%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 230px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 230px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="brand-cell">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="Operations"></asp:Label>
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="My Profile"></asp:Label>
                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="lblNameDisplay0" runat="server" Font-Size="Medium" ForeColor="#666666"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                </td>

                <!-- Left Form Panel: Edit Profile -->
                <td class="form-column" rowspan="2">
                    <asp:Panel ID="Panel3" runat="server" GroupingText="Edit Profile" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblName" runat="server" Text="Full Name"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtName" runat="server" BackColor="White" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtName" ErrorMessage="Please Enter Full Name" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblSurname" runat="server" Text="Surname"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtSurname" runat="server" BackColor="White" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtSurname" ErrorMessage="Please Enter Surname" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEmail" runat="server" Text="Email Address"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" BackColor="White" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please Enter Email Address" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email address." Font-Size="Small" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCountry" runat="server" Text="Country"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddrlCountry" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddrlCountry_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select Country</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddrlCountry" ErrorMessage="Please Select Country" Font-Size="Small" ForeColor="Red" InitialValue="0" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPhoneNumber" runat="server" Text="Phone Number"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtNumber" runat="server" TextMode="Phone" BackColor="White" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtNumber" ErrorMessage="Please enter phone number" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtNumber" ErrorMessage="Invalid number, your phone number must be 10 - 13 digits" Font-Size="Small" ForeColor="Red" ValidationExpression="^\d{10,13}$" ValidationGroup="btnUpdateProfile" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblUpdated" runat="server" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnUpdateProfile" runat="server" BackColor="#339933" BorderColor="#009933" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="36px" Text="Save Changes" Width="170px" OnClick="btnUpdateProfile_Click" ValidationGroup="btnUpdateProfile" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Form Panel: Delete Account -->
                <td class="form-column" rowspan="2">
                    <asp:Panel runat="server" GroupingText="Delete Account" ID="PnlDelete" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEmail0" runat="server" Text="Email Address"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtEmailDelete" runat="server" TextMode="Email" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmailDelete" ErrorMessage="Please Enter Email Address" Font-Size="Small" ForeColor="Red" ValidationGroup="btnDelete" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtEmailDelete" ErrorMessage="Invalid email address." Font-Size="Small" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="btnDelete" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPassword" runat="server" Text="Password:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" BorderStyle="Solid" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtPassword" ErrorMessage="Please Enter Password" Font-Size="Small" ForeColor="Red" ValidationGroup="btnDelete" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnDelete" runat="server" BackColor="#FF3300" BorderColor="#CC3300" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="36px" Text="Delete" Width="140px" ValidationGroup="btnDelete" OnClick="btnDelete_Click" />
                                    &nbsp;&nbsp;&nbsp;&nbsp;
                                    <asp:LinkButton ID="lnkForgotPassword" runat="server" CausesValidation="False" OnClick="lnkForgotPassword_Click">Forgot Password?</asp:LinkButton>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Back Navigation Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/MyOverview.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>