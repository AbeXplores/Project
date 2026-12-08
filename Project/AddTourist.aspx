<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddTourist.aspx.cs" Inherits="Project.AddTourist" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Tourist Dashboard</title>
    <style type="text/css">
        /* Make the body, html, and form take up the full 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Main container table set to 100% width and height */
        .main-table {
            width: 100% !important;
            height: 100% !important;
            border-collapse: collapse;
        }

        .logo-cell {
            width: 260px;
            background-color: #003300;
            text-align: center;
            border-style: outset;
            padding: 10px;
        }

        .header-cell {
            border-style: outset;
            background-color: #FFFFFF;
            text-align: center;
            padding: 15px;
        }

        .sidebar-cell {
            width: 260px;
            background-color: #003300;
            vertical-align: top;
            border-style: outset;
        }

        .form-column {
            width: 40%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-column {
            width: 60%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small text fields and dropdowns */
        .compact-input {
            width: 220px !important;
            max-width: 100%;
            height: 25px;
        }

        .compact-dropdown {
            width: 226px !important;
            max-width: 100%;
            height: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="logo-cell">
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="90%" Style="max-width: 240px; display: block; margin: 0 auto;" Height="90px" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblAddInfo" runat="server" Text="Add Tourist Dashboard:" Font-Bold="True" Font-Size="30pt" ForeColor="Black"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Back" Value="Back" NavigateUrl="~/MaintainTourists.aspx">
                            </asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#339933" />
                        <StaticMenuStyle Height="40px" HorizontalPadding="10px" VerticalPadding="40px" />
                        <StaticSelectedStyle BackColor="#66FF33" />
                    </asp:Menu>
                </td>

                <!-- Tourist Form Column -->
                <td class="form-column">
                    <asp:Panel ID="pnlAddTourist" runat="server" GroupingText="Tourist Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblAddMessage" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblName" runat="server" Text="Enter Tourist name:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="*" ForeColor="Red" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtName" runat="server" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblSurname" runat="server" Text="Enter Tourist surname:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvSurname" runat="server" ErrorMessage="*" ForeColor="Red" ControlToValidate="txtSurname" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtSurname" runat="server" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPhoneNo" runat="server" Text="Enter Tourist phone number:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtPhoneNo" ErrorMessage="*" ForeColor="Red" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RegularExpressionValidator ID="revPhoneNo" runat="server" ControlToValidate="txtPhoneNo" ErrorMessage="Enter 10 - 13 digits!" ForeColor="Red" ValidationExpression="^\d{10,13}$" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEmail" runat="server" Text="Enter Tourist email:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RegularExpressionValidator ID="revAddEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter a valid email!" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCountry" runat="server" Text="Country of Origin:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvCountries" runat="server" ControlToValidate="ddlCountries" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="BtnAdd" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlCountries" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddlCountries_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select A Country</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="BtnAdd" runat="server" Height="32px" Text="Add" Width="147px" BackColor="Green" Font-Bold="True" ForeColor="White" OnClick="BtnAdd_Click" ValidationGroup="BtnAdd" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Tourist GridView Column -->
                <td class="grid-column">
                    <asp:Panel ID="pnlTouristsGrid" runat="server" GroupingText="Tourists" ScrollBars="Both" Height="500px" Width="100%">
                        <asp:GridView ID="gvTourist" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" OnSelectedIndexChanged="gvTourist_SelectedIndexChanged" style="text-align: center">
                            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            <EditRowStyle BackColor="#999999" />
                            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                            <SortedAscendingCellStyle BackColor="#E9E7E2" />
                            <SortedAscendingHeaderStyle BackColor="#506C8C" />
                            <SortedDescendingCellStyle BackColor="#FFFDF8" />
                            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
                        </asp:GridView>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>