<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProcessPayments.aspx.cs" Inherits="Project.ProcessPayments" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Process Payments</title>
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
            padding: 15px 25px;
            vertical-align: middle;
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

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 180px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-small {
            width: 100px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 186px !important;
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
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblPageTitle" runat="server" Font-Bold="True" Font-Size="30pt" ForeColor="Black" Text="Process Payments"></asp:Label>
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

                <!-- Payment Details Form Column -->
                <td class="form-column">
                    <asp:Panel ID="pnlPaymentDetails" runat="server" GroupingText="Payment Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblHeadings" runat="server" Font-Bold="True" ForeColor="#009933" Style="text-decoration: underline" Text="Payment Details" Font-Size="18pt"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label4" runat="server" Font-Bold="True" Text="Booking ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingID" runat="server" CssClass="compact-dropdown" AutoPostBack="True" OnSelectedIndexChanged="ddlBookingID_SelectedIndexChanged">
                                        <asp:ListItem></asp:ListItem>
                                        <asp:ListItem>1</asp:ListItem>
                                        <asp:ListItem>2</asp:ListItem>
                                        <asp:ListItem>3</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddlBookingID" ErrorMessage="Choose a booking ID!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventID" runat="server" Font-Bold="True" Text="Event ID:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtEventID" runat="server" ReadOnly="True" CssClass="compact-small"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Font-Bold="True" Text="Tourist ID:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtTouristID" runat="server" ReadOnly="True" CssClass="compact-small"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblNumberTickets" runat="server" Font-Bold="True" Text="Number of tickets:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtNumberTickets" runat="server" ReadOnly="True" CssClass="compact-small"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblArrivalDate" runat="server" Font-Bold="True" Text="Arrival date:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtArrivalDate" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentMethod" runat="server" Font-Bold="True" Text="Payment method:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPaymentMethod" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentAmount" runat="server" Font-Bold="True" Text="Payment amount:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPaymentAmount" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnProcessPayment" runat="server" BackColor="#009933" Font-Bold="True" ForeColor="White" Height="36px" Text="Process payment" Width="175px" OnClick="btnProcessPayment_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentProcessedOutput" runat="server" Font-Bold="True"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right GridView Column -->
                <td class="grid-column">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Bookings &amp; Payments" Height="560px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="GridView1" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None">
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