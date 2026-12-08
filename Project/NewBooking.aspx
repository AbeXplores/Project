<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NewBooking.aspx.cs" Inherits="Project.BookEvent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Make New Booking</title>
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
            width: 220px !important;
            max-width: 100%;
            height: 26px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 226px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }

        .compact-number {
            width: 90px !important;
            max-width: 100%;
            height: 26px;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Make New Booking"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/Bookings.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>

                <!-- Booking Form Column -->
                <td class="form-column" rowspan="2">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Booking Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventID" runat="server" Text="Event ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddrlEventID" runat="server" AutoPostBack="True" CssClass="compact-dropdown" OnSelectedIndexChanged="ddrlEventID_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select Event ID</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddrlEventID" ErrorMessage="Please select event id" Font-Size="Small" ForeColor="Red" InitialValue="0" ValidationGroup="btnBook" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblArrivalDate" runat="server" Text="Arrival Date:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtDate" runat="server" AutoPostBack="True" TextMode="Date" CssClass="compact-input" OnTextChanged="txtDate_TextChanged"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtDate" ErrorMessage="Please enter date" Font-Size="Small" ForeColor="Red" ValidationGroup="btnBook" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventType" runat="server" Text="Event Type:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtDisplayEventType" runat="server" AutoPostBack="True" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTickets" runat="server" Text="Number of Tickets:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtNumberTickets" runat="server" AutoPostBack="True" TextMode="Number" CssClass="compact-number" OnTextChanged="txtNumberTickets_TextChanged">0</asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtNumberTickets" ErrorMessage="Please enter number of tickets" Font-Size="Small" ForeColor="Red" ValidationGroup="btnBook" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblAmount" runat="server" Text="Payment Amount:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtAmount0" runat="server" AutoPostBack="True" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentMethod" runat="server" Text="Payment Method:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddrlMethod" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddrlMethod_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select payment method</asp:ListItem>
                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                        <asp:ListItem Value="2">Debit Card</asp:ListItem>
                                        <asp:ListItem Value="3">Credit Card</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="ddrlMethod" ErrorMessage="Please select payment method" Font-Size="Small" ForeColor="Red" ValidationGroup="btnBook" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnCancelProgress" runat="server" Height="34px" OnClick="btnCancelProgress_Click" Text="Cancel" Width="105px" CausesValidation="False" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnBook" runat="server" BackColor="#009933" BorderColor="#009933" BorderStyle="Groove" Font-Bold="True" ForeColor="White" Height="34px" OnClick="btnBook_Click" Text="Book" ValidationGroup="btnBook" Width="130px" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Available Events Grid Column -->
                <td class="grid-column" rowspan="2">
                    <asp:Panel ID="pnlEvents" runat="server" GroupingText="Available Events" Height="480px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gdvDisplay" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="gdvDisplay_SelectedIndexChanged" AutoGenerateColumns="False" style="text-align: center">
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
                                <asp:BoundField DataField="Event_Price" HeaderText="Ticket Price" />
                                <asp:BoundField DataField="Max_Visitors" HeaderText="Max Visitors" />
                                <asp:BoundField DataField="Tickets_Available" HeaderText="No. Tickets Available" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Back Navigation Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    &nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>