<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteTourist.aspx.cs" Inherits="Project.DeleteTourist" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delete Tourist Dashboard</title>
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
            text-align: center;
            padding: 15px;
        }

        .sidebar-cell {
            width: 280px;
            background-color: #003300;
            vertical-align: top;
            border-style: outset;
        }

        .form-column {
            width: 35%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-column {
            width: 65%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small text fields */
        .compact-input {
            width: 200px !important;
            max-width: 100%;
            height: 25px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblDeleteInfo" runat="server" Text="Delete Tourist Dashboard:" Font-Bold="True" Font-Size="30pt"></asp:Label>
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

                <!-- Left Form Column: Delete Tourist Controls -->
                <td class="form-column">
                    <asp:Panel ID="pnlDeleteTourist" runat="server" GroupingText="Delete Tourist" Width="100%">
                        <table style="width: 100%; border-spacing: 0 10px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Text="Enter your Tourist ID:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtDeleteTouristID" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="rfvTouristID" runat="server" ControlToValidate="txtDeleteTouristID" ErrorMessage="Please enter your Tourist ID!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblDeleteMessage" runat="server" Font-Bold="True"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="BtnDelete" runat="server" Height="34px" Text="Delete" Width="145px" BackColor="Red" Font-Bold="True" ForeColor="White" OnClientClick="return confirm('Are you sure you want to delete this tourist?');" OnClick="BtnDelete_Click" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right GridView Column -->
                <td class="grid-column">
                    <asp:Panel ID="pnlTouristsGrid" runat="server" GroupingText="Tourists" Height="500px" ScrollBars="Both" Width="100%">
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