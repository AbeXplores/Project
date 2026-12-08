<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="Project.MyBookings" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Bookings</title>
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
        .auto-style1 {
            width: 218px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 12px 15px;
            vertical-align: middle;
        }
        .auto-style2 {
            width: 218px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 15px;
            vertical-align: top;
        }
        .auto-style3 {
            width: 218px;
            border-style: inset;
            border-color: #006600;
            background-color: #006600;
            padding: 10px 15px;
            vertical-align: middle;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="Operations"></asp:Label>
                </td>
                <td class="header-cell">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="My Bookings"></asp:Label>
                </td>
            </tr>

            <!-- Navigation & Main Content Row -->
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="lblZooNavigation" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="NAVIGATION"></asp:Label>
                    <br /><br />
                    <asp:Menu ID="Menu1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyOverview.aspx" Text="My Overview" Value="0"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Bookings.aspx" Text="Bookings" Value="1"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Payment.aspx" Text="Payment" Value="2"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ChatBot.aspx" Text="AI Chat"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckIn.aspx" Text="Check - In" Value="3"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Checkout.aspx" Text="Check Out"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>

                <td class="content-cell" rowspan="2">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="My Bookings" Width="100%">
                        <table style="width: 100%; border-spacing: 0 12px;">
                            <tr>
                                <td>
                                    <asp:Button ID="btnAvailableEvents" runat="server" BackColor="#669999" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnAvailableEvents_Click" Text="Available Events" Width="180px" />
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp;
                                </td>
                                <td>
                                    <asp:Button ID="btnNewBooking0" runat="server" BackColor="#006600" BorderColor="#003300" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnNewBooking_Click" Text="+ New Booking" Width="165px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnUpdate0" runat="server" BackColor="#0099CC" BorderColor="#0099CC" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnUpdate_Click" Text="Update Booking" Width="165px" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnCancelBooking0" runat="server" BackColor="#FF3300" BorderColor="Red" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnCancelBooking_Click" Text="Cancel Booking" Width="165px" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <asp:Label ID="lblUpcomingEvents" runat="server" Font-Bold="True" Font-Size="Large" Text="Booked Events:"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <asp:Panel ID="pnlBookingsGrid" runat="server" ScrollBars="Both" Height="293px" Width="100%">
                                        <asp:GridView ID="gdvDisplayEvents" runat="server" Width="100%" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                                            <Columns>
                                                <asp:BoundField DataField="Booking_ID" HeaderText="Booking ID" />
                                                <asp:BoundField DataField="Event_ID" HeaderText="Event ID" />
                                                <asp:BoundField DataField="Event_Name" HeaderText="Event Name" />
                                                <asp:BoundField DataField="Number_Tickets" HeaderText="No Tickets" />
                                                <asp:BoundField DataField="Arrive_Date" HeaderText="Arrival Date" DataFormatString="{0:yyyy/MM/dd}" />
                                                <asp:BoundField DataField="Payment_Method" HeaderText="Payment Method" />
                                                <asp:BoundField DataField="Payment_Amount" HeaderText="Payment Amount" DataFormatString="{0:C}" />
                                                <asp:BoundField DataField="Payment_Made" HeaderText="Payment Status" />
                                            </Columns>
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
                <td class="auto-style3">
                    <asp:Menu ID="Menu2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyProfile.aspx" Text="My Profile"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                    <asp:Label ID="lblNameDisplay" runat="server" Font-Size="Small" ForeColor="#CCCCCC"></asp:Label>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>