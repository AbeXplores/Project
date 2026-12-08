<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangeBooking.aspx.cs" Inherits="Project.ChangeBooking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Update Tourist Bookings</title>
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

        .form-column {
            width: 40%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-column {
            width: 60%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small text fields and dropdowns */
        .compact-input {
            width: 210px !important;
            max-width: 100%;
            height: 25px;
        }

        .compact-dropdown {
            width: 216px !important;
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
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td colspan="2" class="header-cell">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="30pt" Text="Update Tourist Bookings"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Back" Value="Back" NavigateUrl="~/MaintainBookings.aspx">
                            </asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#339933" />
                        <StaticMenuStyle Height="40px" HorizontalPadding="10px" VerticalPadding="40px" />
                        <StaticSelectedStyle BackColor="#66FF33" />
                    </asp:Menu>
                </td>

                <!-- Left Form Column -->
                <td class="form-column">
                    <asp:Panel ID="pnlUpdateForm" runat="server" GroupingText="Booking Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Text="Tourist ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtTouristID" ErrorMessage="*" ForeColor="Red" ValidationGroup="TouristID" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtTouristID" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-bottom: 6px;">
                                    <asp:Button ID="btnLoadBookings" runat="server" Height="29px" OnClick="btnLoadBookings_Click" Text="Load Bookings" ValidationGroup="TouristID" Width="135px" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID" runat="server" Text="Booking ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlBookingID" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlBookingID_SelectedIndexChanged" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventID" runat="server" Text="Event ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddlEventID" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventID" runat="server" CssClass="compact-dropdown">
                                        <asp:ListItem Value="0">Select Event ID</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblDate" runat="server" Text="Arrive Date"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtDate" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label1" runat="server" Text="Number of Tickets"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtNumTickets" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtNumTickets" runat="server" AutoPostBack="True" OnTextChanged="txtNumTickets_TextChanged" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentMethod" runat="server" Text="Payment Method"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="ddlPaymentMethod" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="compact-dropdown">
                                        <asp:ListItem Value="0">Select Payment Method</asp:ListItem>
                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                        <asp:ListItem Value="2">Debit Card</asp:ListItem>
                                        <asp:ListItem Value="3">Credit Card</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentAmt" runat="server" Text="Payment Amount"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPaymentAmount" runat="server" AutoPostBack="True" OnTextChanged="txtPaymentAmount_TextChanged" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:CheckBox ID="cbxPayment" runat="server" Text="Made Payment" />
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="btnUpdate" runat="server" BackColor="#00CC00" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnUpdate_Click" Text="Update" Width="105px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" Height="32px" OnClick="btnCancel_Click" Text="Cancel" Width="105px" CausesValidation="False" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblOutput" runat="server" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right GridViews Column -->
                <td class="grid-column">
                    <asp:Panel ID="pnlBookings" runat="server" GroupingText="All Bookings" Height="280px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvTouristBookings" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" style="text-align: center">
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
                    <br />
                    <asp:Panel ID="pnlEvents" runat="server" GroupingText="All Events" Height="280px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvEvents" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" style="text-align: center">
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