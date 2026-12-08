<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyOverview.aspx.cs" Inherits="Project.MyOverview" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Overview</title>
    <style type="text/css">
        /* Make html, body, and form fill 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        .main-table {
            width: 100% !important;
            height: 100% !important;
            border-collapse: collapse;
        }

        .auto-style4 {
            width: 595px;
            height: 71px;
        }
        .auto-style5 {
            height: 71px;
            text-align: left;
            padding-left: 15px;
        }
        .auto-style2 {
            width: 595px;
            vertical-align: top;
            padding: 12px;
        }
        .auto-style3 {
            vertical-align: top;
            padding: 8px;
        }
        .auto-style6 {
            width: 595px;
            height: 91px;
            padding: 12px;
            vertical-align: middle;
        }
        .auto-style7 {
            vertical-align: top;
            padding: 8px;
        }
        .auto-style9 {
            width: 72%;
            vertical-align: top;
            padding: 8px;
        }
        .auto-style10 {
            width: 35%;
            vertical-align: top;
            padding: 8px;
        }
        .kpi-inner {
            padding: 12px;
            width: 100%;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <tr>
                <td class="auto-style4" style="border-style: inset; border-color: #006600; background-color: #006600; padding: 10px 12px;">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#999999" Text="Operations"></asp:Label>
                </td>
                <td class="auto-style5" colspan="2" style="border-style: double">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="X-Large" Text="My Overview"></asp:Label>
                    <br />
                    <asp:Label ID="lblNameDisplay0" runat="server" Font-Size="Small" ForeColor="#999999"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style2" style="border-style: inset; border-color: #006600; background-color: #006600" rowspan="2">
                    <asp:Label ID="lblZooNavigation" runat="server" Font-Size="Small" ForeColor="#999999" Text="NAVIGATION"></asp:Label>
                    <br /><br />
                    <asp:Menu ID="Menu1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyOverview.aspx" Text="My Overview" Value="0"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Bookings.aspx" Text="Bookings" Value="1"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Payment.aspx" Text="Payment" Value="2"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ChatBot.aspx" Text="AI Chat" Value="Chat"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckIn.aspx" Text="Check - In" Value="3"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Checkout.aspx" Text="Check Out"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>
                <td class="auto-style9" rowspan="3">
                    <asp:Panel ID="Panel2" runat="server" Height="455px" Width="100%" GroupingText="Available &amp; Upcoming Events" ScrollBars="Both">
                        <asp:GridView ID="gdvDisplayEvents" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="gdvDisplayEvents_SelectedIndexChanged" AutoGenerateColumns="False" style="text-align: center">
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
                <td class="auto-style10">
                    <asp:Panel ID="Panel3" runat="server" Height="115px" Width="100%" BorderColor="Black" BorderStyle="Groove">
                        <div class="kpi-inner">
                            <asp:Label ID="lblInformation0" runat="server" Font-Bold="True" Text="Total Visits"></asp:Label>
                            <br /><br />
                            <asp:Label ID="lblDisplayVisits" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="#006600"></asp:Label>
                        </div>
                    </asp:Panel>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Panel ID="Panel4" runat="server" Height="112px" Width="100%" BorderColor="Black" BorderStyle="Groove">
                        <div class="kpi-inner">
                            <asp:Label ID="lblInformation1" runat="server" Font-Bold="True" Text="Booked Events"></asp:Label>
                            <br /><br />
                            <asp:Label ID="lblBookedDisplay" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="#0099FF"></asp:Label>
                        </div>
                    </asp:Panel>
                </td>
            </tr>
            <tr>
                <td class="auto-style6" style="border-style: inset; border-color: #006600; background-color: #006600">
                    <asp:Menu ID="Menu2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyProfile.aspx" Text="My Profile"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                    <asp:Label ID="lblNameDisplay" runat="server" Font-Size="Small" ForeColor="#999999"></asp:Label>
                </td>
                <td class="auto-style7">
                    <asp:Panel ID="Panel5" runat="server" Height="109px" Width="100%" BorderColor="Black" BorderStyle="Groove">
                        <div class="kpi-inner">
                            <asp:Label ID="lblInformation2" runat="server" Font-Bold="True" Text="Total Spent"></asp:Label>
                            <br /><br />
                            <asp:Label ID="lblDisplaySpent" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="#660066"></asp:Label>
                        </div>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>