<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bookings.aspx.cs" Inherits="Project.Bookings" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bookings</title>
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

        .content-cell {
            vertical-align: top;
            padding: 15px 20px;
        }

        /* Compact styling for neat search input and action bar */
        .compact-input {
            width: 280px !important;
            max-width: 100%;
            height: 26px;
            box-sizing: border-box;
        }

        .action-bar {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0 14px 0;
        }

        .action-bar td {
            vertical-align: middle;
            padding: 4px 0;
            text-align: right;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Bookings"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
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
                            <asp:MenuItem NavigateUrl="~/Checkout.aspx" Text="Check Out"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>

                <!-- Bookings Workspace Column -->
                <td class="content-cell" rowspan="3">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Manage Bookings &amp; Events" Width="100%">
                        <div style="padding: 10px 6px;">
                            <asp:Label ID="lblSearch" runat="server" Font-Bold="True" Text="Type To Search Event:"></asp:Label>
                            &nbsp;&nbsp;
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="compact-input" OnTextChanged="txtSearch_TextChanged" TextMode="Search"></asp:TextBox>
                            &nbsp;&nbsp;
                            <asp:Button ID="btnSearch" runat="server" BackColor="#CCCCCC" Font-Bold="True" Height="28px" Text="Search" ValidationGroup="btnSearch" Width="85px" OnClick="btnSearch_Click" />
                            &nbsp;&nbsp;
                            <asp:Button ID="btnReload" runat="server" BackColor="#CCFFFF" Font-Bold="True" Height="28px" Text="Reload" Width="85px" OnClick="btnReload_Click" CausesValidation="False" />
                            &nbsp;&nbsp;
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtSearch" ErrorMessage="*" ForeColor="Red" ValidationGroup="btnSearch" Display="Dynamic"></asp:RequiredFieldValidator>

                            <table class="action-bar">
                                <tr>
                                    <td style="text-align: left;">
                                        <asp:Button ID="btnMyBookings" runat="server" BackColor="#669999" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnMyBookings_Click" Text="My Bookings" Width="175px" CausesValidation="False" />
                                    </td>
                                    <td>
                                        <asp:Button ID="btnNewBooking" runat="server" BackColor="#006600" BorderColor="#003300" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnNewBooking_Click" Text="+ New Booking" Width="150px" CausesValidation="False" />
                                        &nbsp;&nbsp;
                                        <asp:Button ID="btnUpdateBooking" runat="server" Font-Bold="True" Height="32px" OnClick="btnUpdateBooking_Click" Text="Update Booking" Width="150px" CausesValidation="False" />
                                        &nbsp;&nbsp;
                                        <asp:Button ID="btnCancelBooking" runat="server" BackColor="#FF3300" BorderColor="Red" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnCancelBooking_Click" Text="Cancel Booking" Width="145px" CausesValidation="False" />
                                    </td>
                                </tr>
                            </table>

                            <asp:Panel ID="Panel2" runat="server" GroupingText="Available Events:" Height="410px" ScrollBars="Both" Width="100%">
                                <asp:GridView ID="gdvDisplayEvents" runat="server" Width="100%" OnSelectedIndexChanged="gdvDisplayEvents_SelectedIndexChanged" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                                        <asp:BoundField DataField="Event_ID" HeaderText="Event ID" />
                                        <asp:BoundField DataField="Event_Name" HeaderText="Event Name" />
                                        <asp:BoundField DataField="Event_Price" HeaderText="Ticket Price" DataFormatString="{0:C}" />
                                        <asp:BoundField DataField="Max_Visitors" HeaderText="Max Visitors" />
                                        <asp:BoundField DataField="Tickets_Available" HeaderText="No. Tickets Available" />
                                        <asp:BoundField DataField="Status" HeaderText="Status" />
                                    </Columns>
                                </asp:GridView>
                            </asp:Panel>
                        </div>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Profile Row -->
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

            <!-- Sign Out Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Sign Out" NavigateUrl="~/Default.aspx"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>