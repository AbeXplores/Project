<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteEvent.aspx.cs" Inherits="Project.DeleteEvent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delete Event</title>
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

        .grid-section {
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small dropdowns */
        .compact-dropdown {
            width: 220px !important;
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
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblChangeEvent" runat="server" Text="Delete Event" BackColor="White" Font-Bold="True" Font-Size="30pt" ForeColor="Black"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell" rowspan="2">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
                        <DynamicHoverStyle BackColor="#339933" />
                        <Items>
                            <asp:MenuItem Text="Back" Value="Back" NavigateUrl="~/MaintainEventsTypes.aspx">
                            </asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#339933" />
                        <StaticMenuStyle Height="40px" HorizontalPadding="10px" VerticalPadding="40px" />
                        <StaticSelectedStyle BackColor="#66FF33" />
                    </asp:Menu>
                </td>

                <!-- Left Form Panel: Delete Event -->
                <td class="form-column">
                    <asp:Panel ID="pnlDeletEvent" runat="server" GroupingText="Delete Event" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventName0" runat="server" Text="Event ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="ddlEventID" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="DeletEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventID" runat="server" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblConfirmM" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnDelete" runat="server" BackColor="Red" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnDelete_Click" Text="Delete Event" ValidationGroup="DeletEvent" Width="145px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" Height="32px" OnClick="btnCancel_Click" Text="Cancel" Width="90px" CausesValidation="False" />
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnYes" runat="server" BackColor="Red" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnYes_Click" Text="Yes" Visible="False" Width="95px" CausesValidation="False" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnNo" runat="server" Height="32px" OnClick="btnCancel_Click" Text="No" Visible="False" Width="95px" CausesValidation="False" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Form Panel: Delete Event Type -->
                <td class="form-column">
                    <asp:Panel ID="pnlDeleteET" runat="server" GroupingText="Delete Event Type" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEtID" runat="server" Text="Event Type ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="ddlEventTypeID" ErrorMessage="*" ForeColor="Red" ValidationGroup="DeleteET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventTypeID" runat="server" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblETMessage" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblConfirm" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnDeleteET" runat="server" BackColor="Red" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnDeleteET_Click" Text="Delete Event Type" ValidationGroup="DeleteET" Width="155px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnETCancel" runat="server" Height="32px" OnClick="btnETCancel_Click" Text="Cancel" Width="90px" CausesValidation="False" />
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Button ID="btnETYes" runat="server" BackColor="Red" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnETYes_Click" Text="Yes" Visible="False" Width="95px" CausesValidation="False" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnETNo" runat="server" Height="32px" Text="No" Visible="False" Width="95px" CausesValidation="False" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Bottom Row: All Current Events GridView -->
            <tr>
                <td class="grid-section" colspan="2">
                    <asp:Panel ID="pnlDisplay" runat="server" GroupingText="All Current Events" Height="300px" ScrollBars="Both" Width="100%">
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