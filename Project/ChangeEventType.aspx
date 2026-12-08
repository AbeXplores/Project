<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangeEventType.aspx.cs" Inherits="Project.ChangeEventType" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Change Event Details</title>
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

        /* Compact styling for neat, small text fields and dropdowns */
        .compact-input {
            width: 220px !important;
            max-width: 100%;
            height: 25px;
        }

        .compact-dropdown {
            width: 226px !important;
            max-width: 100%;
            height: 30px;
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
                    <!-- Large, well-fitted logo -->
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/zims_zoo_logo.png" Width="95%" Style="max-width: 265px; height: auto; display: block; margin: 0 auto;" />
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblChangeEvent" runat="server" Text="Change Event Details" BackColor="White" Font-Bold="True" Font-Size="30pt" ForeColor="Black"></asp:Label>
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

                <!-- Left Form Panel: Change Event Details -->
                <td class="form-column">
                    <asp:Panel ID="pnlChangeEvent" runat="server" GroupingText="Change Event Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventID" runat="server" Text="Event ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="ddlEventID" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlEventID_SelectedIndexChanged" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblUpdEventTyepeID" runat="server" Text="Event Type ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="ddlUpdEventTypeID" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateEvent" InitialValue="0" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlUpdEventTypeID" runat="server" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCapacity" runat="server" Text="Capacity"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtCapacity" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtCapacity" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblStatus" runat="server" Text="Status"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlSetStatus" runat="server" CssClass="compact-dropdown">
                                        <asp:ListItem Value="1">Active</asp:ListItem>
                                        <asp:ListItem Value="2">Inactive</asp:ListItem>
                                        <asp:ListItem Value="3">Full</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPrice" runat="server" Text="Price"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtPrice" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtPrice" runat="server" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblAvailable" runat="server" Text="Spaces Available"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtAvailable" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateEvent" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtAvailable" runat="server" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblMessage0" runat="server" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnSubmit" runat="server" BackColor="#FF9900" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnSubmit_Click" Text="Update Event" ValidationGroup="UpdateEvent" Width="135px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnCancel" runat="server" Height="32px" OnClick="btnCancel_Click" Text="Cancel" Width="90px" CausesValidation="False" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Form Panel: Change Event Type Details -->
                <td class="form-column">
                    <asp:Panel ID="pnlUpdEventType" runat="server" GroupingText="Change Event Type Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblEvenntTypeID" runat="server" Text="Event Type ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="ddlEventTypeID" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlEventTypeID" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlEventTypeID_SelectedIndexChanged" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEventName" runat="server" Text="Event Name"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEventType" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtEventType" runat="server" BackColor="White" OnTextChanged="txtEventType_TextChanged" CssClass="compact-input"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblDesc" runat="server" Text="Event Description:"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtDesc" ErrorMessage="*" ForeColor="Red" ValidationGroup="UpdateET" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" CssClass="compact-multiline"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnUpdate" runat="server" BackColor="#FF9900" Font-Bold="True" ForeColor="White" Height="32px" OnClick="btnUpdate_Click" Text="Update Event Type" ValidationGroup="UpdateET" Width="155px" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnEventTypeCancel" runat="server" CausesValidation="False" Height="32px" OnClick="btnEventTypeCancel_Click" Text="Cancel" Width="90px" />
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Bottom Row: Events GridView -->
            <tr>
                <td class="grid-section" colspan="2">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Events" Height="260px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvEvents" runat="server" OnSelectedIndexChanged="gvEvents_SelectedIndexChanged" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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