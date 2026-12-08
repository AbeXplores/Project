<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckInTourist.aspx.cs" Inherits="Project.CheckInTourist" %>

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

        .content-cell {
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small text fields and dropdowns */
        .compact-input {
            width: 200px !important;
            max-width: 100%;
            height: 25px;
        }

        .compact-dropdown {
            width: 206px !important;
            max-width: 100%;
            height: 28px;
        }
        .auto-style1 {
            width: 280px;
            background-color: #003300;
            text-align: center;
            border-style: outset;
            padding: 10px;
            height: 35px;
        }
        .auto-style2 {
            border-style: double;
            background-color: #FFFFFF;
            padding: 15px 25px;
            vertical-align: middle;
            height: 35px;
        }
        .auto-style3 {
            height: 43px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="auto-style1">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="auto-style2">
                    <asp:Label ID="lblHeading" runat="server" Style="font-size: 28pt; font-weight: 700;" Text="Check-in" ForeColor="Black"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Maintain" Value="Maintain">
                                <asp:MenuItem NavigateUrl="~/MaintainTourists.aspx" Text="Maintain Tourists" Value="Maintain Tourists"></asp:MenuItem>
                                <asp:MenuItem NavigateUrl="~/ValidateUser.aspx" Text="Maintain Event Types" Value="Maintain Event Types"></asp:MenuItem>
                                <asp:MenuItem NavigateUrl="~/MaintainBookings.aspx" Text="Maintain Bookings" Value="Maintain Bookings"></asp:MenuItem>
                            </asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ProcessPayments.aspx" Text="Process Payments" Value="Process Payments"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckInTourist.aspx" Text="Check-In" Value="Check-In"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Reports.aspx" Text="Reports" Value="Reports"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/StaffMenu.aspx" Text="Staff Menu" Value="Staff Menu"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Default.aspx" Text="Log Out" Value="Log Out"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#339933" />
                        <StaticMenuStyle Height="40px" HorizontalPadding="10px" VerticalPadding="40px" />
                        <StaticSelectedStyle BackColor="#66FF33" />
                    </asp:Menu>
                </td>

                <!-- Right Checking Details & Grid -->
                <td class="content-cell">
                    <asp:Panel ID="pnlCheckingDetails" runat="server" GroupingText="Checking Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Text="Tourist ID:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvTouristId" runat="server" ControlToValidate="txtTouristID" ErrorMessage="*" ForeColor="Red" ValidationGroup="TouristID" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtTouristID" runat="server" CssClass="compact-input" CausesValidation="True" TextMode="Number" OnTextChanged="txtTouristID_TextChanged"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-bottom: 6px;" class="auto-style3">
                                    <asp:Button ID="btnEnter" runat="server" BackColor="#999999" Font-Bold="True" ForeColor="White" Height="34px" Text="Enter" Width="194px" OnClick="btnEnter_Click" ValidationGroup="TouristID" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID2" runat="server" Text="BookingID :"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvBookingID" runat="server" ControlToValidate="ddlBookingEventsStaffcheckin" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="BookingID" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingEventsStaffcheckin" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddlBookingEventsStaffcheckin_SelectedIndexChanged" AutoPostBack="True">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnCheck0" runat="server" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="36px" OnClick="btnCheck_Click" Text="Check In" Width="194px" ValidationGroup="BookingID" />
                                    <br /><br />
                                    <asp:Button ID="btnDone" runat="server" BackColor="#009900" Font-Bold="True" ForeColor="White" Height="36px" Text="Done" Width="194px" OnClick="btnDone_Click" />
                                    <br /><br />
                                    <asp:Label ID="lblOutput" runat="server" Font-Bold="True" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Panel ID="pnlBookings" runat="server" GroupingText="Bookings" ScrollBars="Both" Height="260px" Width="100%">
                                        <asp:GridView ID="gvBookingsStaffside" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
        </table>
    </form>
</body>
</html>