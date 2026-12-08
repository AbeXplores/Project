<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookingConfirmation.aspx.cs" Inherits="Project.BookingConfirmation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your Booking Confirmation</title>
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
            padding: 12px 15px;
            vertical-align: middle;
        }

        .content-cell {
            vertical-align: top;
            padding: 20px 25px;
        }

        .confirmation-card {
            max-width: 620px;
            width: 100%;
            background-color: #FFFFFF;
            padding: 16px 20px;
            box-sizing: border-box;
        }

        .detail-label {
            font-weight: bold;
            width: 190px;
            padding: 9px 12px 9px 0;
            text-align: right;
            vertical-align: middle;
        }

        .detail-value {
            padding: 9px 0 9px 12px;
            text-align: left;
            vertical-align: middle;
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
                <td class="header-cell">
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Your Booking Confirmation"></asp:Label>
                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="lblNameDisplay0" runat="server" Font-Size="Medium" ForeColor="#666666"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                </td>

                <!-- Booking Confirmation Panel -->
                <td class="content-cell">
                    <div class="confirmation-card">
                        <asp:Panel ID="Panel2" runat="server" GroupingText="Booking Confirmation" Width="100%">
                            <table style="width: 100%; border-collapse: collapse; margin-top: 10px;">
                                <tr>
                                    <td class="detail-label">
                                        <asp:Label ID="lblEventName0" runat="server">Event Name:</asp:Label>
                                    </td>
                                    <td class="detail-value">
                                        <asp:Label ID="lblEventNameDisplay" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="detail-label">
                                        <asp:Label ID="lblDate0" runat="server">Date Of Arrival:</asp:Label>
                                    </td>
                                    <td class="detail-value">
                                        <asp:Label ID="lblDateDisplay" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="detail-label">
                                        <asp:Label ID="lblEventPrice" runat="server">Price Per Ticket:</asp:Label>
                                    </td>
                                    <td class="detail-value">
                                        <asp:Label ID="lblEventP" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="detail-label">
                                        <asp:Label ID="lblNumTickets" runat="server">Number of Tickets:</asp:Label>
                                    </td>
                                    <td class="detail-value">
                                        <asp:Label ID="lblNumTicketsDisplay" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="detail-label">
                                        <asp:Label ID="lblAmountToPay" runat="server">Amount To Pay:</asp:Label>
                                    </td>
                                    <td class="detail-value">
                                        <asp:Label ID="lblAmountDisplay" runat="server" Font-Bold="True" ForeColor="#006600"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="detail-label"></td>
                                    <td class="detail-value" style="padding-top: 18px;">
                                        <asp:Button ID="btnLater" runat="server" Height="36px" OnClick="btnDone2_Click" Text="Later" Width="150px" />
                                        &nbsp;&nbsp;&nbsp;
                                        <asp:Button ID="btnPayNow" runat="server" BackColor="#339933" Font-Bold="True" ForeColor="White" Height="36px" OnClick="btnPayNow_Click" Text="Pay Now" Width="165px" />
                                    </td>
                                </tr>
                            </table>
                        </asp:Panel>
                    </div>
                </td>
            </tr>

            <!-- Back Navigation Footer Row -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Back" NavigateUrl="~/MyOverview.aspx" Value="Back"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>
                <td></td>
            </tr>
        </table>
    </form>
</body>
</html>