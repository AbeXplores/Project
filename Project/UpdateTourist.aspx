<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateTourist.aspx.cs" Inherits="Project.UpdateTourist" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Update Tourist Dashboard</title>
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

        .logo-cell {
            width: 280px;
            background-color: #003300;
            text-align: center;
            border-style: outset;
            padding: 10px;
        }

        .header-cell {
            border-style: double;
            background-color: #FFFFFF;
            padding: 15px 25px;
            vertical-align: middle;
        }

        .sidebar-cell {
            width: 280px;
            background-color: #003300;
            vertical-align: top;
            border-style: outset;
        }

        .form-column {
            width: 45%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-column {
            width: 55%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 210px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-small {
            width: 90px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 216px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <form id="form2" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblUpdateInfo" runat="server" Text="Update Tourist Dashboard:" Font-Bold="True" Font-Size="30pt"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Back" Value="Back" NavigateUrl="~/MaintainTourists.aspx"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#339933" />
                        <StaticMenuStyle Height="40px" HorizontalPadding="10px" VerticalPadding="40px" />
                        <StaticSelectedStyle BackColor="#66FF33" />
                    </asp:Menu>
                </td>

                <!-- Update Tourist Form Column -->
                <td class="form-column">
                    <asp:Panel ID="pnlUpdateTourist" runat="server" GroupingText="Update Tourist Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblUpdMessage" runat="server" Font-Bold="True"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Font-Bold="True" Text="Enter Tourist ID:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtUpdTouristID" runat="server" AutoPostBack="True" OnTextChanged="txtUpdTouristID_TextChanged" TextMode="Number" CssClass="compact-small"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvTouristID" runat="server" ControlToValidate="txtUpdTouristID" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblName" runat="server" Font-Bold="True" Text="Enter Name:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtUpdName" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtUpdName" ErrorMessage="*" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblSurname" runat="server" Font-Bold="True" Text="Enter Surname:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtUpdSurname" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvSurname" runat="server" ErrorMessage="*" ForeColor="Red" ControlToValidate="txtUpdSurname" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPhoneNo" runat="server" Font-Bold="True" Text="Enter phone number:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtUpdPhoneNo" runat="server" OnTextChanged="txtUpdPhoneNo_TextChanged" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtUpdPhoneNo" ErrorMessage="*" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:RegularExpressionValidator ID="revUpdPhoneNo" runat="server" ControlToValidate="txtUpdPhoneNo" ErrorMessage="Enter 10- 13 digits!" ForeColor="Red" ValidationExpression="^\d{10,13}$" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEmail" runat="server" Font-Bold="True" Text="Enter Email:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtUpdEmail" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtUpdEmail" ErrorMessage="*" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtUpdEmail" ErrorMessage="Enter a valid email!" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCountry" runat="server" Font-Bold="True" Text="Country of Origin:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlUpdCountries" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddlUpdCountries_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select a Country</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvUpdCountries" runat="server" ControlToValidate="ddlUpdCountries" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="BtnUpdate" runat="server" Height="34px" Text="Update" Width="150px" BackColor="Green" Font-Bold="True" ForeColor="White" OnClick="BtnUpdate_Click" ValidationGroup="btnUpdate" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right GridView Column -->
                <td class="grid-column">
                    <asp:Panel ID="pnlTouristsGrid" runat="server" GroupingText="Tourists" Height="480px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="GridView1" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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