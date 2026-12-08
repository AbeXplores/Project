<%@ Page Language="C#" MaintainScrollPositionOnPostBack="true" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="Project.Reports" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reports</title>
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
            border-style: double;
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

        .parameters-section {
            vertical-align: top;
            padding: 15px 15px 8px 15px;
        }

        .results-section {
            vertical-align: top;
            padding: 8px 15px 15px 15px;
        }

        .param-label {
            font-weight: bold;
            display: inline-block;
            margin-bottom: 4px;
        }

        /* Compact styling for neat, small dropdowns and date fields */
        .compact-input {
            width: 170px !important;
            max-width: 100%;
            height: 26px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 210px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }

        .compact-sort {
            width: 150px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }

        .result-grid-col {
            width: 50%;
            vertical-align: top;
            padding-right: 12px;
        }

        .result-chart-col {
            width: 50%;
            vertical-align: top;
            padding-left: 12px;
            text-align: center;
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
                <td class="header-cell">
                    <asp:Label ID="txtReports" runat="server" Font-Bold="True" Font-Size="30pt" Text="REPORTS"></asp:Label>
                </td>
            </tr>

            <!-- Parameters Row -->
            <tr>
                <td class="sidebar-cell" rowspan="2">
                    <asp:Menu ID="Menu4" runat="server" BackColor="#003300" DynamicHorizontalOffset="13" Font-Bold="True" Font-Size="13pt" ForeColor="White" Height="100%" StaticSubMenuIndent="25px" Width="100%">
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

                <td class="parameters-section">
                    <asp:Panel ID="pnlParameters" runat="server" GroupingText="Report Parameters" Width="100%">
                        <table style="width: 100%; border-spacing: 0 10px;">
                            <tr>
                                <td style="width: 16%;">
                                    <asp:Label ID="lblReportType" runat="server" CssClass="param-label" Text="Report type:"></asp:Label>
                                </td>
                                <td colspan="3">
                                    <asp:DropDownList ID="ddReportType" runat="server" AutoPostBack="True" CssClass="compact-dropdown" OnSelectedIndexChanged="ddReportType_SelectedIndexChanged">
                                        <asp:ListItem Value=" ">Select Report</asp:ListItem>
                                        <asp:ListItem>Number of Bookings per Time Period</asp:ListItem>
                                        <asp:ListItem>Top 5 Event Types per Time Period</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;&nbsp;
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddReportType" InitialValue=" " ErrorMessage="Please select the report you want!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblStartDate" runat="server" CssClass="param-label" Text="Start Date:"></asp:Label>
                                </td>
                                <td style="width: 34%;">
                                    <asp:TextBox ID="calStartDate" runat="server" TextMode="Date" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="calStartDate" ErrorMessage="Please select the start date!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                                <td style="width: 16%;">
                                    <asp:Label ID="lblEndDate" runat="server" CssClass="param-label" Text="End Date:"></asp:Label>
                                </td>
                                <td style="width: 34%;">
                                    <asp:TextBox ID="calEndDate" runat="server" TextMode="Date" CssClass="compact-input"></asp:TextBox>
                                    <br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="calEndDate" ErrorMessage="Please select the end date!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblSortBy" runat="server" CssClass="param-label" Text="Sort By:"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddSortBy" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddSortBy_SelectedIndexChanged" CssClass="compact-sort">
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:Label ID="lblSortOrder" runat="server" CssClass="param-label" Text="Sort Order:"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddSortOrder" runat="server" CssClass="compact-sort">
                                        <asp:ListItem></asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="3" style="padding-top: 6px;">
                                    <asp:Button ID="btnGenerateReport" runat="server" Height="36px" Text="📊 Generate Report" Width="175px" OnClick="btnGenerateReport_Click" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnExportReport" runat="server" Text="Export Report" Visible="False" Height="36px" Width="140px" OnClick="btnExportReport_Click" />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnClear" runat="server" Height="36px" Text="↻ Clear" Width="115px" OnClick="btnClear0_Click" CausesValidation="False" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4">
                                    <asp:Label ID="lblDisplay1" runat="server" Font-Bold="True"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Results Row -->
            <tr>
                <td class="results-section">
                    <asp:Panel ID="pnlResults" runat="server" GroupingText="Reports Results" Height="420px" ScrollBars="Both" Visible="False" Width="100%">
                        <table style="width: 100%; border-collapse: collapse;">
                            <tr>
                                <td class="result-grid-col">
                                    <asp:GridView ID="gvReport" runat="server" Width="100%" AutoGenerateColumns="True" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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
                                </td>
                                <td class="result-chart-col">
                                    <asp:Chart ID="Chart1" runat="server" Height="320px" Width="480px" OnLoad="Chart1_Load">
                                        <Series>
                                            <asp:Series ChartType="Column" Name="Series1">
                                            </asp:Series>
                                        </Series>
                                        <ChartAreas>
                                            <asp:ChartArea Name="ChartArea1">
                                                <AxisX Title="Event Name">
                                                </AxisX>
                                                <AxisY Title="Number of Bookings">
                                                </AxisY>
                                            </asp:ChartArea>
                                        </ChartAreas>
                                    </asp:Chart>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>