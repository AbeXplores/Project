<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MaintainBookings.aspx.cs" Inherits="Project.MaintainBookings" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Booking Management Dashboard</title>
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
            border-style: outset;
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

        .button-cell {
            width: 33.33%;
            text-align: center;
            vertical-align: middle;
            padding: 20px 10px;
            height: 80px;
        }

        .grid-section {
            vertical-align: top;
            padding: 15px;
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
                <td class="header-cell" colspan="3">
                    <asp:Label ID="lblHeader" runat="server" Font-Size="32pt" Text="Booking Management Dashboard" Font-Bold="True"></asp:Label>
                </td>
            </tr>

            <!-- Action Buttons Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell" rowspan="2">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="#999999" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Maintain" Value="Maintain">
                                <asp:MenuItem NavigateUrl="~/MaintainBookings.aspx" Text="Maintain Bookings" Value="Maintain Bookings"></asp:MenuItem>
                                <asp:MenuItem NavigateUrl="~/ValidateUser.aspx" Text="Maintain Event Types" Value="Maintain Event Types"></asp:MenuItem>
                                <asp:MenuItem NavigateUrl="~/MaintainTourists.aspx" Text="Maintain Tourists" Value="Maintain Tourists"></asp:MenuItem>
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

                <!-- Action Buttons -->
                <td class="button-cell">
                    <asp:Button ID="btnAddBooking" runat="server" Font-Bold="True" Height="50px" Text="Add New Booking" Width="210px" BackColor="#009933" ForeColor="White" OnClick="btnAddBooking_Click" BorderColor="#00FF99" BorderStyle="Groove" />
                </td>
                <td class="button-cell">
                    <asp:Button ID="btnUpdBooking" runat="server" Font-Bold="True" Height="50px" Text="Update A Booking" Width="210px" BackColor="#999999" ForeColor="White" OnClick="btnUpdBooking_Click" BorderColor="#999999" BorderStyle="Groove" />
                </td>
                <td class="button-cell">
                    <asp:Button ID="btnDelete" runat="server" Font-Bold="True" Height="50px" Text="Delete A Booking" Width="210px" BackColor="Red" ForeColor="White" OnClick="btnDelete_Click" BorderColor="Red" BorderStyle="Groove" />
                </td>
            </tr>

            <!-- Bottom Row: All Current Bookings GridView -->
            <tr>
                <td class="grid-section" colspan="3">
                    <asp:Panel ID="pnlBookings" runat="server" Font-Bold="True" GroupingText="All Current Bookings" Height="420px" ScrollBars="Both" Width="100%">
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
    </form>
</body>
</html>