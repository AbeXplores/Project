<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Project.Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payments</title>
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
            width: 50%;
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 200px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-small {
            width: 110px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 206px !important;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Payments"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/MyOverview.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>

                <!-- Left Panel: Booking & Payment Details -->
                <td class="form-column" rowspan="2">
                    <asp:Panel ID="pnlBookingDetails" runat="server" GroupingText="Payment details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" ForeColor="#009933" Style="text-decoration: underline" Text="Payment details:"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID" runat="server" Font-Bold="True" Text="Booking ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingID" runat="server" CssClass="compact-dropdown" AutoPostBack="True" OnSelectedIndexChanged="ddlBookingID_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlBookingID" ErrorMessage="Choose a booking ID!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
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
                                    <asp:TextBox ID="txtTouristID" runat="server" CssClass="compact-small"></asp:TextBox>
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
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Panel: Payment Method & Totals -->
                <td class="form-column" rowspan="2">
                    <asp:Panel ID="pnlPaymentMethod" runat="server" GroupingText="Payment method" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblHeading2" runat="server" Font-Bold="True" ForeColor="#009933" Style="text-decoration: underline" Text="Payment method"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentMethod" runat="server" Font-Bold="True" Text="Payment method:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="compact-dropdown">
                                        <asp:ListItem></asp:ListItem>
                                        <asp:ListItem>Cash</asp:ListItem>
                                        <asp:ListItem>Credit Card</asp:ListItem>
                                        <asp:ListItem>Debit Card</asp:ListItem>
                                    </asp:DropDownList>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlPaymentMethod" ErrorMessage="Choose a payment method!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPaymentDate" runat="server" Font-Bold="True" Text="Payment date:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPaymentDate" runat="server" TextMode="Date" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtPaymentDate" ErrorMessage="Please choose a date!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblAmount" runat="server" Font-Bold="True" Text="Amount (ZAR):"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtAmount" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTax" runat="server" Font-Bold="True" Text="Tax (15%):"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtTax" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblTotalAmount" runat="server" Font-Bold="True" Text="Total Amount (ZAR):"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtTotalAmount" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="btnMakePayment" runat="server" BackColor="#009933" Font-Bold="True" ForeColor="White" Height="36px" OnClick="btnMakePayment_Click" Text="Make payment" Width="210px" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblOutput" runat="server" Font-Bold="True" Visible="False"></asp:Label>
                                </td>
                            </tr>
                        </table>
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