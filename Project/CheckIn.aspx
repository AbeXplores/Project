<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckIn.aspx.cs" Inherits="Project.CheckIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Check-In</title>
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
            padding: 10px 15px;
            vertical-align: middle;
        }

        .content-cell {
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small dropdowns/inputs */
        .compact-dropdown {
            width: 210px !important;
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
                <td class="brand-cell">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="Operations"></asp:Label>
                </td>
                <td class="header-cell">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Check - In"></asp:Label>
                </td>
            </tr>

            <!-- Navigation & Main Content Row -->
            <tr>
                <td class="sidebar-cell">
                    <asp:Label ID="lblZooNavigation" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="NAVIGATION"></asp:Label>
                    <br /><br />
                    <asp:Menu ID="Menu1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyOverview.aspx" Text="My Overview" Value="0"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Bookings.aspx" Text="Bookings" Value="1"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Payment.aspx" Text="Payment" Value="2"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ChatBot.aspx" Text="AI Chat"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckIn.aspx" Text="Check - In" Value="3"></asp:MenuItem>
                            <asp:MenuItem Text="Check Out" Value="5" NavigateUrl="~/Checkout.aspx"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>

                <td class="content-cell" rowspan="3">
                    <asp:Panel ID="pnlCheckDetails" runat="server" GroupingText="Checking Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID" runat="server" Text="Enter booking ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvBookingIDTourist1" runat="server" ControlToValidate="ddlBookingEvents0" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingEvents0" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlBookingEvents0_SelectedIndexChanged" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnCheck" runat="server" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnCheck_Click" Text="Check In" Width="140px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnpayment" runat="server" BackColor="#FF9900" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnpayment_Click" Text="Payment" Width="140px" Visible="False" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblOutput" runat="server" Font-Bold="True" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Panel ID="pnlCurrentBookings" runat="server" GroupingText="Current Bookings" ScrollBars="Both" Height="340px" Width="100%">
                                        <asp:GridView ID="gvBookings" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                    </asp:Panel>
                </td>
            </tr>

            <!-- Profile Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyProfile.aspx" Text="My Profile"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                    <asp:Label ID="lblNameDisplay" runat="server" Font-Size="Small" ForeColor="#CCCCCC"></asp:Label>
                </td>
            </tr>

            <!-- Sign Out Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Sign Out" NavigateUrl="~/Default.aspx"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>