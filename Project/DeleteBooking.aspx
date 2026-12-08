<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteBooking.aspx.cs" Inherits="Project.DeleteBooking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delete Booking Dashboard</title>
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
            width: 50%;
            vertical-align: top;
            padding: 15px;
        }

        .confirm-column {
            width: 50%;
            vertical-align: middle;
            padding: 15px;
        }

        .grid-section {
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
    <form id="form2" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblDeleteInfo" runat="server" Text="Delete Booking Dashboard:" Font-Bold="True" Font-Size="30pt"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell" rowspan="2">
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

                <!-- Left Form Panel: Delete Booking Controls -->
                <td class="form-column">
                    <asp:Panel ID="pnlDeleteForm" runat="server" GroupingText="Select Booking to Delete" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblTouristID" runat="server" Text="Tourist ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtTouristID" ErrorMessage="*" ForeColor="Red" ValidationGroup="TouristID" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtTouristID" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-bottom: 6px;">
                                    <asp:Button ID="btnLoad" runat="server" Height="32px" OnClick="btnLoad_Click" Text="Load" Width="140px" ValidationGroup="TouristID" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblBookingID" runat="server" Text="Enter Booking ID:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlBookingID" ErrorMessage="Enter Booking ID" ForeColor="Red" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingID" runat="server" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="BtnDelete" runat="server" Height="32px" Text="Delete" Width="125px" BackColor="Red" Font-Bold="True" ForeColor="White" OnClientClick="return confirm('Are you sure you want to delete this booking?');" OnClick="BtnDelete_Click" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" Height="32px" Text="Cancel" Width="125px" BackColor="#999999" Font-Bold="True" ForeColor="White" OnClick="btnCancel_Click" CausesValidation="False" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Confirmation / Message Column -->
                <td class="confirm-column">
                    <asp:Label ID="lblDeleteMessage" runat="server" Font-Bold="True" Font-Size="Medium"></asp:Label>
                    <br /><br />
                    <asp:Button ID="btnYes" runat="server" BackColor="Red" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnYes_Click" Text="Yes" Visible="False" Width="95px" CausesValidation="False" />
                    &nbsp;&nbsp;
                    <asp:Button ID="btnNo" runat="server" BackColor="#999999" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnNo_Click" Text="No" Visible="False" Width="95px" CausesValidation="False" />
                </td>
            </tr>

            <!-- Bottom Row: Bookings GridView -->
            <tr>
                <td class="grid-section" colspan="2">
                    <asp:Panel ID="pnlBookings" runat="server" GroupingText="Bookings" Height="340px" ScrollBars="Both" Width="100%">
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