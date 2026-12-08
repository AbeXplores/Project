<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddEventType.aspx.cs" Inherits="Project.AddEventType" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add New Event</title>
    <style type="text/css">
        /* Make the body, html, and form take up the full 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Main container table set to 100% width and height */
        .main-table {
            width: 100% !important;
            height: 100% !important;
            border-collapse: collapse;
        }

        .sidebar-cell {
            width: 260px;
            background-color: #003300;
            vertical-align: top;
            border-style: outset;
        }

        .logo-cell {
            width: 260px;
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

        .form-column {
            width: 50%;
            vertical-align: top;
            padding: 15px;
        }

        .grid-section {
            vertical-align: top;
            padding: 15px;
        }

        /* Compact styling for neat, small text fields and dropdowns */
        .compact-input {
            width: 220px !important;
            max-width: 100%;
            height: 25px;
        }

        .compact-multiline {
            width: 220px !important;
            max-width: 100%;
            height: 60px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="logo-cell">
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="90%" Style="max-width: 240px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblAddEvent0" runat="server" Text="Add New Event" BackColor="White" Font-Bold="True" Font-Size="30pt" ForeColor="Black"></asp:Label>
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

                <!-- Left Form Panel: Add Event -->
                <td class="form-column">
                    <asp:Panel ID="pnlAddEvent" runat="server" GroupingText="Add Event" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventTypeID" runat="server" Text="Event Type ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvID" runat="server" ControlToValidate="ddlEventTypeID" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="AddEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventTypeID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlEventTypeID_SelectedIndexChanged" CssClass="compact-input">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventName0" runat="server" Text="Event Name"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtEventNameDisplay" ErrorMessage="*" ForeColor="Red" ValidationGroup="AddEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtEventNameDisplay" runat="server" ReadOnly="True" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCapacity" runat="server" Text="Capacity"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtCapacity" ErrorMessage="*" ForeColor="Red" ValidationGroup="AddEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtCapacity" runat="server" AutoPostBack="True" CausesValidation="True" OnTextChanged="txtCapacity_TextChanged" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPrice" runat="server" Text="Price"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="*" ForeColor="Red" ValidationGroup="AddEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtPrice" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblStatus" runat="server" Text="Status"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlSetStatus" runat="server" CssClass="compact-input">
                                        <asp:ListItem Value="0">Active</asp:ListItem>
                                        <asp:ListItem Value="1">Inactive</asp:ListItem>
                                        <asp:ListItem Value="2">Full</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="btnSubmit" runat="server" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnSubmit_Click" Text="Create Event" ValidationGroup="AddEvent" Width="130px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" Height="32px" OnClick="btnCancel_Click" Text="Cancel" Width="100px" CausesValidation="False" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblMessage" runat="server" Font-Size="12pt" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Form Panel: Add Event Type -->
                <td class="form-column">
                    <asp:Panel ID="pnlEventType" runat="server" GroupingText="Add Event Type" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventName" runat="server" Text="Event Name"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEventName" ErrorMessage="*" ForeColor="Red" ValidationGroup="AddET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtEventName" runat="server" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventDescr" runat="server" Text="Event Description"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtEventDesc" ErrorMessage="*" ForeColor="Red" ValidationGroup="AddET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtEventDesc" runat="server" TextMode="MultiLine" CssClass="compact-multiline"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="btnEventTypeAdd" runat="server" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="32px" Text="Create Event Type" Width="145px" OnClick="btnEventTypeAdd_Click" ValidationGroup="AddET" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancelEventType" runat="server" Height="32px" Text="Cancel" Width="100px" CausesValidation="False" OnClick="btnCancelEventType_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventMessage" runat="server" Font-Size="12pt" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Bottom Row: GridView -->
            <tr>
                <td class="grid-section" colspan="2">
                    <asp:Panel ID="Panel2" runat="server" GroupingText="Event Types" ScrollBars="Both" Height="260px" Width="100%">
                        <asp:GridView ID="gvEventTypes" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" OnSelectedIndexChanged="gvEventTypes_SelectedIndexChanged" style="text-align: center">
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