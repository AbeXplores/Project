<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MaintainTourists.aspx.cs" Inherits="Project.MaintainTourists" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tourist Dashboard</title>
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

        #Menu1 ul.static { height: 40px; padding: 40px 10px 40px 10px; }
        #Menu1 ul { list-style: none; margin: 0; padding: 0; width: auto; }
        #Menu1 a.popout { background-image: url("mvwres://System.Web,%20Version=4.0.0.0,%20Culture=neutral,%20PublicKeyToken=b03f5f7f11d50a3a/Menu_Popout.gif"); background-repeat: no-repeat; background-position: right center; padding-right: 14px; }
        #Menu1 a { color: White; font-size: 13pt; font-weight: bold; text-decoration: none; white-space: nowrap; display: block; }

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

        .button-cell {
            width: 33.33%;
            text-align: center;
            vertical-align: middle;
            padding: 20px 10px;
            height: 80px;
        }

        .grid-section {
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
                <td class="logo-cell">
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="3">
                    <asp:Label ID="lblHeader" runat="server" Text="Tourist Dashboard" Font-Bold="True" Font-Size="32pt"></asp:Label>
                </td>
            </tr>

            <!-- Action Buttons Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell" rowspan="2">
                    <asp:Menu ID="Menu2" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="#999999" Height="100%" StaticSubMenuIndent="25px" Width="100%">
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

                <!-- Action Buttons -->
                <td class="button-cell">
                    <asp:Button ID="btnAdd" runat="server" Height="42px" OnClick="btnAdd_Click" Text="Add a Tourist" Width="210px" BackColor="#00CC00" Font-Bold="True" ForeColor="White" />
                </td>
                <td class="button-cell">
                    <asp:Button ID="btnUpdate" runat="server" Height="42px" OnClick="btnUpdate_Click" Text="Update Tourist Details" BackColor="#999999" Width="210px" Font-Bold="True" ForeColor="White" />
                </td>
                <td class="button-cell">
                    <asp:Button ID="btnDelete" runat="server" Height="42px" OnClick="btnDelete_Click" Text="Delete Tourist" BackColor="Red" Width="210px" Font-Bold="True" ForeColor="White" />
                </td>
            </tr>

            <!-- Bottom Row: Current Tourists GridView -->
            <tr>
                <td class="grid-section" colspan="3">
                    <asp:Label ID="lblTourists" runat="server" Font-Bold="True" Font-Size="15pt" Text="Current Tourists:"></asp:Label>
                    <br /><br />
                    <asp:Panel ID="pnlTourists" runat="server" GroupingText="Current Tourists" Height="420px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvTourists" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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