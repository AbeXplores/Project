<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CancelBooking.aspx.cs" Inherits="Project.Cancel" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cancel Booking</title>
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
            width: 44%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-column {
            width: 56%;
            vertical-align: top;
            padding: 15px;
        }

        .status-cell {
            vertical-align: top;
            padding: 12px 20px;
        }

        /* Compact styling for neat dropdown */
        .compact-dropdown {
            width: 210px !important;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Cancel Booking"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                </td>

                <!-- Cancel Booking Form & Confirmation Column -->
                <td class="form-column">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Cancel Booking" Width="100%">
                        <table style="width: 100%; border-spacing: 0 10px; padding: 8px;">
                            <tr>
                                <td style="width: 130px;">
                                    <asp:Label ID="lblEventID" runat="server" Font-Bold="True" Text="Booking ID:"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddrlBookingID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddrlBookingID_SelectedIndexChanged" CssClass="compact-dropdown">
                                        <asp:ListItem Value="0">Select Booking ID</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddrlBookingID" ErrorMessage="Please Select Event ID" Font-Size="Small" ForeColor="Red" ValidationGroup="btnCancelBooking" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnCancelBooking" runat="server" BackColor="#FF3300" BorderColor="#006600" BorderStyle="Outset" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnCancelBooking_Click" Text="Cancel Booking" Width="155px" ValidationGroup="btnCancelBooking" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2" style="padding-top: 12px;">
                                    <asp:Panel ID="Panel2" runat="server" Width="100%" Height="190px">
                                        <asp:Label ID="lblDeleteInfo" runat="server" Font-Bold="True" Font-Size="Large" Text="Canceling Booking event" Visible="False"></asp:Label>
                                        <br /><br />
                                        <asp:Label ID="lblQuestion" runat="server" ForeColor="#666666" Text="This will permanently delete your booking and all associated data. This cannot be undone." Visible="False"></asp:Label>
                                        <br /><br />
                                        <asp:Button ID="btnCancelProgress" runat="server" Font-Bold="True" ForeColor="Green" Height="32px" OnClick="btnCancelProgress_Click" Text="Back" Visible="False" Width="105px" CausesValidation="False" />
                                        &nbsp;&nbsp;&nbsp;
                                        <asp:Button ID="btnProceed" runat="server" Font-Bold="True" ForeColor="Red" Height="32px" Text="Proceed to Cancel" Visible="False" Width="195px" OnClick="btnProceed_Click" />
                                    </asp:Panel>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Booked Events Grid Column -->
                <td class="grid-column">
                    <asp:Panel ID="pnlEvents" runat="server" GroupingText="Booked Events" Height="336px" ScrollBars="Both" Width="100%">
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
                                <asp:BoundField DataField="Payment_Amount" HeaderText="Paymount Amount" DataFormatString="{0:C}" />
                                <asp:BoundField DataField="Payment_Made" HeaderText="Payment Status" />
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Footer & Status Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/Bookings.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>
                <td class="status-cell" colspan="2">
                    <asp:Label ID="lblConfirmation" runat="server" Font-Bold="True" ForeColor="Green"></asp:Label>
                    <br />
                    <asp:Label ID="lblError" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>