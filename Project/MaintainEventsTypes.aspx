<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MaintainEventsTypes.aspx.cs" Inherits="Project.MaintainEventsTypes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Maintain Event Types</title>
    <link rel="stylesheet" type="text/css" href="MyCSS.css" />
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

        .controls-section {
            vertical-align: top;
            padding: 15px 15px 5px 15px;
        }

        .grid-section {
            vertical-align: top;
            padding: 10px 15px 15px 15px;
        }

        /* Compact styling for neat search input and status filter */
        .compact-search {
            width: 280px !important;
            max-width: 100%;
            height: 26px;
        }

        .compact-dropdown {
            max-width: 100%;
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
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt">Maintain Event Types</asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell" rowspan="2">
                    <asp:Menu ID="Menu1" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="#999999" Height="100%" StaticSubMenuIndent="25px" Width="100%">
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

                <!-- Search, Filter, and CRUD Action Controls -->
                <td class="controls-section" colspan="2">
                    <table style="width: 100%; border-spacing: 0 10px;">
                        <tr>
                            <td style="width: 60%; vertical-align: bottom;">
                                <asp:Label ID="lblSearchEvent" runat="server" Text="Search events"></asp:Label>
                                <br />
                                <asp:TextBox ID="txtSearchEvent" runat="server" ForeColor="Black" CssClass="compact-search" OnTextChanged="txtSearchEvent_TextChanged"></asp:TextBox>
                                &nbsp;&nbsp;
                                <asp:Button ID="btnSearch" runat="server" BackColor="#66FF99" Font-Bold="True" Height="30px" Text="Search" Width="110px" OnClick="btnSearch_Click" />
                                &nbsp;&nbsp;
                                <asp:Button ID="btnReload" runat="server" BackColor="#66FF99" Font-Bold="True" Height="30px" Text="Reload Table" Width="120px" OnClick="btnReload_Click" />
                            </td>
                            <td style="width: 40%; text-align: center; vertical-align: bottom;">
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="compact-dropdown" AutoPostBack="True" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged" Width="189px">
                                    <asp:ListItem>Select Status</asp:ListItem>
                                    <asp:ListItem Value="1">Active</asp:ListItem>
                                    <asp:ListItem Value="2">Inactive</asp:ListItem>
                                    <asp:ListItem Value="3">Full</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" style="padding-top: 8px;">
                                <asp:Button ID="btnAddEvent" runat="server" Text="+ Add Event Type" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="34px" Width="165px" OnClick="btnAddEvent_Click" />
                                &nbsp;&nbsp;&nbsp;
                                <asp:Button ID="btnChangeEvent" runat="server" Text="Change Event Type Details" BackColor="#FF6600" Font-Bold="True" ForeColor="White" Height="34px" Width="215px" OnClick="btnChangeEvent_Click" />
                                &nbsp;&nbsp;&nbsp;
                                <asp:Button ID="btnDeleteEvent" runat="server" Text="Delete Event Type" BackColor="Red" Font-Bold="True" ForeColor="White" Height="34px" Width="165px" OnClick="btnDeleteEvent_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>

            <!-- Bottom Row: Current Events GridView -->
            <tr>
                <td class="grid-section" colspan="2">
                    <asp:Label ID="lblEventsHeading" runat="server" Font-Bold="True" Font-Size="X-Large">Current Events</asp:Label>
                    <br /><br />
                    <asp:Panel ID="pnlGridView" runat="server" ScrollBars="Both" Wrap="False" GroupingText="Current Events" Height="360px" Width="94%">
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