<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="Project.Checkout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Check-out</title>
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
            padding: 10px 15px;
            vertical-align: middle;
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

        /* Compact styling for neat, small dropdowns and inputs */
        .compact-dropdown {
            width: 220px !important;
            max-width: 100%;
            height: 30px;
        }

        .compact-multiline {
            width: 240px !important;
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
                <td class="brand-cell">
                    <asp:Label ID="lblZooInfo" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="ZooInfoSys"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Screenshot 2026-08-10 122157.png" Style="max-height: 45px; width: auto; vertical-align: middle;" />
                    <br />
                    <asp:Label ID="lblZooInfo0" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="Operations"></asp:Label>
                </td>
                <td class="header-cell" colspan="2">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Check-out"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Navigation Sidebar -->
                <td class="sidebar-cell">
                    <asp:Menu ID="Menu1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyOverview.aspx" Text="My Overview" Value="0"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Bookings.aspx" Text="Bookings" Value="1"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Payment.aspx" Text="Payment" Value="2"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ChatBot.aspx" Text="AI Chat" Value="AI Chat"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckIn.aspx" Text="Check - In" Value="3"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Checkout.aspx" Text="Check Out" Value="5"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>

                <!-- Left Form Column: Confirm Exit -->
                <td class="form-column">
                    <asp:Panel ID="pnlExit" runat="server" GroupingText="Check-Out Details" Width="100%">
                        <table style="width: 100%; border-spacing: 0 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblVerifyExit" runat="server" Font-Size="Medium" Text="Enter Booking ID"></asp:Label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddlBookingIDDetails" ErrorMessage="*" ForeColor="Red" InitialValue="0" ValidationGroup="exit" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <br />
                                    <asp:DropDownList ID="ddlBookingIDDetails" runat="server" CssClass="compact-dropdown" OnSelectedIndexChanged="ddlBookingIDDetails_SelectedIndexChanged" AutoPostBack="True">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnConfirmExit" runat="server" Height="36px" Text="Confirm Exit" Width="160px" BackColor="#33CC33" Font-Bold="True" ForeColor="White" OnClick="btnConfirmExit_Click" ValidationGroup="exit" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblConfirmMessage" runat="server" Font-Bold="True" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>

                <!-- Right Form Column: Rating & Review -->
                <td class="form-column">
                    <asp:Panel ID="pnlRating" runat="server" GroupingText="Feedback (Optional)" Width="100%">
                        <table style="width: 100%; border-spacing: 0 6px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblOptional" runat="server" Font-Italic="True" ForeColor="#666666" Text="Optional"></asp:Label>
                                    <br />
                                    <asp:Label ID="lblRating" runat="server" Font-Bold="True" Text="Rate us:"></asp:Label>
                                    <br />
                                    <asp:RadioButton ID="rbStar1" runat="server" GroupName="Rating" Text="★" /><br />
                                    <asp:RadioButton ID="rbStar2" runat="server" GroupName="Rating" Text="★★" /><br />
                                    <asp:RadioButton ID="rbStar3" runat="server" GroupName="Rating" Text="★★★" /><br />
                                    <asp:RadioButton ID="rbStar4" runat="server" GroupName="Rating" Text="★★★★" /><br />
                                    <asp:RadioButton ID="rbStar5" runat="server" GroupName="Rating" Text="★★★★★" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblResults" runat="server" ForeColor="Green"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblReview" runat="server" Text="Write a review"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtInputreview" runat="server" MaxLength="45" TextMode="MultiLine" CssClass="compact-multiline"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 8px;">
                                    <asp:Button ID="btnSubmitRating" runat="server" BackColor="#33CC33" Font-Bold="True" ForeColor="White" Height="36px" OnClick="btnSubmitRating_Click" Text="Submit rating" Width="160px" ValidationGroup="btnConfirmExit" />
                                    &nbsp;&nbsp;
                                    <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Profile Footer + Bottom GridView Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyProfile.aspx" Text="My Profile"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                    <asp:Label ID="lblNameDisplay" runat="server" Font-Size="Small" ForeColor="#CCCCCC"></asp:Label>
                </td>
                <td class="grid-section" rowspan="2" colspan="2">
                    <asp:Panel ID="Panel1" runat="server" GroupingText="Your information" Height="240px" ScrollBars="Both" Width="100%">
                        <asp:GridView ID="gvTouristActivitySummary" runat="server" Width="100%" CellPadding="4" ForeColor="#333333" GridLines="None" style="text-align: center">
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

            <!-- Sign Out Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Sign Out" NavigateUrl="~/Default.aspx"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                    </asp:Menu>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>