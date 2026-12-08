<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateBooking.aspx.cs" Inherits="Project.UpdateBooking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Update Booking</title>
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
            width: 42%;
            vertical-align: top;
            padding: 15px;
        }

        .grids-column {
            width: 58%;
            vertical-align: top;
            padding: 15px;
        }

        .status-cell {
            vertical-align: top;
            padding: 12px 15px;
            border-style: groove;
            border-color: #000000;
        }

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 210px !important;
            max-width: 100%;
            height: 26px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 216px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }

        .compact-number {
            width: 85px !important;
            max-width: 100%;
            height: 26px;
            box-sizing: border-box;
        }
        .auto-style1 {
            vertical-align: top;
            padding: 12px 15px;
            border-style: groove;
            border-color: #000000;
            width: 45%;
        }
        .auto-style2 {
            width: 45%;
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
                <td class="brand-cell">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="Operations"></asp:Label>
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Update Booking"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                </td>

                <!-- Update Booking Form Column -->
                <td class="auto-style2">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Update Booking Details" Width="100%" BorderColor="Black" BorderStyle="Groove">
                        <table style="width: 98%; border-spacing: 0 7px; padding: 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID" runat="server" Font-Bold="True" Text="Booking ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlBookingID_SelectedIndexChanged" CssClass="compact-dropdown">
                                        <asp:ListItem Value="0">Select Booking ID</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="ddlBookingID" ErrorMessage="Please select booking id" Font-Size="Small" ForeColor="Red" InitialValue="0" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventID" runat="server" Font-Bold="True" Text="Event ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddrlEventID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddrlEventID_SelectedIndexChanged" CssClass="compact-dropdown">
                                        <asp:ListItem Value="0">Select Event ID</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddrlEventID" ErrorMessage="Please select event id" Font-Size="Small" ForeColor="Red" InitialValue="0" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventType" runat="server" Font-Bold="True" Text="Event Type:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtDisplayEventType" runat="server" AutoPostBack="True" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblArrivalDate" runat="server" Font-Bold="True" Text="Arrival Date:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtDate" runat="server" AutoPostBack="True" TextMode="Date" OnTextChanged="txtDate_TextChanged" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtDate" ErrorMessage="Please select date" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTickets" runat="server" Font-Bold="True" Text="Number of Tickets:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtNumberTickets" runat="server" AutoPostBack="True" TextMode="Number" OnTextChanged="txtNumberTickets_TextChanged" CssClass="compact-number"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtNumberTickets" ErrorMessage="Please enter number of tickets" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblAmount" runat="server" Font-Bold="True" Text="Payment Amount:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtAmount0" runat="server" AutoPostBack="True" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentMethod" runat="server" Font-Bold="True" Text="Payment Method:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddrlMethod" runat="server" CssClass="compact-dropdown">
                                        <asp:ListItem Value="">Select payment method</asp:ListItem>
                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                        <asp:ListItem Value="2">Debit Card</asp:ListItem>
                                        <asp:ListItem Value="3">Credit Card</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="ddrlMethod" ErrorMessage="Please select payment method" Font-Size="Small" ForeColor="Red" ValidationGroup="btnUpdate" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnCancel" runat="server" Height="34px" OnClick="btnCancel_Click" Text="Cancel" Width="125px" CausesValidation="False" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnUpdate" runat="server" Height="34px" OnClick="btnUpdate_Click" Text="Update" ValidationGroup="btnUpdate" Width="135px" BackColor="#33CC33" Font-Bold="True" ForeColor="White" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Booked & Available Events Grids Column -->
                <td class="grids-column">
                    <table style="width: 100%; border-collapse: collapse;">
                        <tr>
                            <td style="padding-bottom: 12px;">
                                <asp:Panel ID="pnlEvents" runat="server" GroupingText="Booked Events" Height="235px" ScrollBars="Both" Width="100%">
                                    <asp:GridView ID="gdvDisplayBookings" runat="server" Width="100%" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                                            <asp:BoundField DataField="Arrive_Date" HeaderText="Arrive Date" DataFormatString="{0:yyyy/MM/dd}" />
                                            <asp:BoundField DataField="Payment_Method" HeaderText="Payment Method" />
                                            <asp:BoundField DataField="Payment_Amount" HeaderText="Payment Amount" DataFormatString="{0:C}" />
                                            <asp:BoundField DataField="Payment_Made" HeaderText="Payment Status" />
                                        </Columns>
                                    </asp:GridView>
                                </asp:Panel>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Panel ID="Panel3" runat="server" GroupingText="Available Events:" Height="225px" ScrollBars="Both" Width="100%">
                                    <asp:GridView ID="gdvDisplayEvents0" runat="server" Width="100%" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>

            <!-- Footer & Confirmation Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/Bookings.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>
                <td class="auto-style1">
                    <asp:Label ID="lblError" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
                </td>
                <td class="status-cell">
                    <asp:Panel ID="Panel2" runat="server" BorderColor="Black" BorderStyle="Double" GroupingText="Confirmation Of Update" Visible="False" Width="100%">
                        <div style="padding: 10px;">
                            <asp:Label ID="lblConfirmation" runat="server" Font-Bold="True" Visible="False">Your Booking has been updated successfully</asp:Label>
                            <br /><br />
                            <asp:Button ID="btnDone" runat="server" Height="32px" OnClick="btnDone_Click" Text="Later" Width="125px" />
                            &nbsp;&nbsp;&nbsp;
                            <asp:Button ID="btnPayNow" runat="server" BackColor="#339933" BorderColor="#006600" BorderStyle="Double" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnPayNow_Click" Text="Pay Now" Visible="False" Width="150px" />
                        </div>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>