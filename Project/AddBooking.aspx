<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddBooking.aspx.cs" Inherits="Project.AddBooking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Booking Dashboard</title>
    <style type="text/css">
        /* Make the body, html, and form take up the full 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 969px;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Set main container table to 100% width and height */
        .auto-style1 {
            width: 100% !important;
            height: 100% !important;
            border-collapse: collapse;
        }
        .auto-style6 {
            width: 260px;
        }
        .auto-style16 {
            height: 26px;
        }
        .auto-style15 {
            width: 50%;
            vertical-align: top;
        }
        .auto-style17 {
            height: auto;
        }
        .auto-style19 {
            width: 260px;
            height: auto;
            text-align: center;
            background-color: #003300;
        }
        .auto-style20 {
            height: 65px;
        }
        .auto-style21 {
            height: 52px;
        }
        .auto-style22 {
            height: auto;
        }

        /* Compact styling for small/neat text fields and dropdowns */
        .compact-input {
            width: 240px !important;
            max-width: 100%;
            height: 24px;
        }
    </style>
</head>
<body>
    <form id="form2" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style19">
                    <!-- Larger, well-fitted image -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="90%" Style="max-width: 240px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="auto-style22" colspan="2" style="border-style: outset">
                    <br />
                    <asp:Label ID="lblAddBooking" runat="server" Text="Add Booking Dashboard:" Font-Bold="True" Font-Size="35px" style="text-align: center; display: block;"></asp:Label>
                    <br />
                </td>
            </tr>
            <tr>
                <td class="auto-style6" rowspan="3" style="background-color: #003300; vertical-align: top;">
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
            </tr>
            <tr>
                <td class="auto-style2" rowspan="2" style="vertical-align: top;">
                    <asp:Panel ID="Panel1" runat="server" Height="100%">
                        <table style="width:100%; height: 100%;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Text="Enter Tourist ID:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtTouristID" runat="server" TextMode="Number" CssClass="compact-input" MaxLength="10" AutoPostBack="True" OnTextChanged="txtTouristID_TextChanged"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvTouristID" runat="server" ControlToValidate="txtTouristID" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br /><br />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style16">
                                    <asp:Label ID="lblEventID" runat="server" Text="Event ID:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlEventID" runat="server" CssClass="compact-input">
                                        <asp:ListItem Value="0">Select Event ID</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvEventID" runat="server" ControlToValidate="ddlEventID" ErrorMessage="*" ForeColor="Red" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br /><br />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style16">
                                    <asp:Label ID="lblNoOfTickets" runat="server" Text="No Of Tickets:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtNoOfTickets" runat="server" AutoPostBack="True" OnTextChanged="txtNoOfTickets_TextChanged" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtNoOfTickets" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br /><br />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style16">
                                    <asp:Label ID="lblDate" runat="server" Text="Check In Date:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtArriveDate" runat="server" TextMode="Date" OnTextChanged="txtArriveDate_TextChanged" CssClass="compact-input"></asp:TextBox>
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtArriveDate" ErrorMessage="*" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br /><br />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style17">
                                    <asp:Label ID="lblPaymentMethod" runat="server" Text="Payment Method:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="compact-input">
                                        <asp:ListItem Value="0">Select a Payment Method</asp:ListItem>
                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                        <asp:ListItem Value="2">Debit Card</asp:ListItem>
                                        <asp:ListItem Value="3">Credit Card</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlPaymentMethod" Display="Dynamic" ErrorMessage="*" ForeColor="Red" InitialValue="0"></asp:RequiredFieldValidator>
                                    <br /><br />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style20">
                                    <asp:CheckBox ID="cbxPayment" runat="server" OnCheckedChanged="cbxPayment_CheckedChanged" Text="Made Payment" />
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style21">
                                    <asp:Label ID="lblAmount" runat="server" Text="Amount R:" Font-Bold="True"></asp:Label>
                                    <asp:Label ID="lblAmountOutput" runat="server" Font-Bold="True"></asp:Label>
                                    <br /><br />
                                    <asp:Label ID="lblOutput" runat="server" ForeColor="Green"></asp:Label>
                                    <br /><br />
                                    <asp:Button ID="BtnAddBooking" runat="server" BackColor="Green" Font-Bold="True" ForeColor="White" Height="36px" OnClick="BtnAddBooking_Click" Text="Add" Width="98px" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" BackColor="White" Font-Bold="True" ForeColor="Black" Height="36px" OnClick="btnCancel_Click" Text="Cancel" Width="115px" />
                                    <br /><br />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
                <td class="auto-style15" style="vertical-align: top;">
                    <asp:Panel ID="pnlTourist" runat="server" GroupingText="Tourists" Height="305px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvTourists" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" style="text-align: center">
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
                    <asp:Panel ID="pnlEvents" runat="server" GroupingText="Events" Height="413px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvEvents" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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