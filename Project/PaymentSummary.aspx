<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaymentSummary.aspx.cs" Inherits="Project.PaymentSummary" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #00CC66">
<head runat="server">
    <title>Payment Summary</title>
    <style type="text/css">
        /* Make html, body, and form fill 100% viewport width and height */
        html, body, form {
            width: 100%;
            height: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            background-color: #00CC66;
        }

        /* Main layout table set to 100% width and height */
        .main-table {
            width: 100%;
            height: 100%;
            border-collapse: collapse;
        }

        .header-section {
            text-align: center;
            padding: 25px 15px 10px 15px;
            vertical-align: top;
        }

        .summary-section {
            text-align: center;
            vertical-align: top;
            padding: 15px;
        }

        .summary-box {
            width: 440px;
            max-width: 95%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 22px 26px;
            text-align: left;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .summary-row {
            padding: 6px 0;
            border-bottom: 1px solid #EEEEEE;
        }

        .summary-label {
            display: inline-block;
            width: 165px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="header-section">
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt" Text="Payment Summary"></asp:Label>
                </td>
            </tr>

            <!-- Centered Payment Summary Card Row -->
            <tr>
                <td class="summary-section">
                    <div class="summary-box">
                        <asp:Panel ID="pnlSummary" runat="server" GroupingText="Receipt Details" Width="100%">
                            <table style="width: 100%; border-collapse: collapse; margin-top: 8px;">
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblBookingID" runat="server" CssClass="summary-label" Text="Booking ID:"></asp:Label>
                                        <asp:Label ID="lblBookingIDOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblTouristID" runat="server" CssClass="summary-label" Text="Tourist Name:"></asp:Label>
                                        <asp:Label ID="lblTouristNameOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblEventID0" runat="server" CssClass="summary-label" Text="Event ID:"></asp:Label>
                                        <asp:Label ID="lblEventIDOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblEventName0" runat="server" CssClass="summary-label" Text="Event Name:"></asp:Label>
                                        <asp:Label ID="lblEventNameOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblNumberTickets0" runat="server" CssClass="summary-label" Text="Number of Tickets:"></asp:Label>
                                        <asp:Label ID="lblNumTicketsOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblArrivalDate0" runat="server" CssClass="summary-label" Text="Arrival Date:"></asp:Label>
                                        <asp:Label ID="lblArrivalDateOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblPaymentDate0" runat="server" CssClass="summary-label" Text="Payment Date:"></asp:Label>
                                        <asp:Label ID="lblPaymentDateOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblPaymentMethod0" runat="server" CssClass="summary-label" Text="Payment Method:"></asp:Label>
                                        <asp:Label ID="lblPaymentMethodOutput" runat="server"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="summary-row">
                                        <asp:Label ID="lblToatlPaid0" runat="server" CssClass="summary-label" Text="Total Paid:"></asp:Label>
                                        <asp:Label ID="lblTotalPaidOutput" runat="server" Font-Bold="True" ForeColor="#006600"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 16px; text-align: center;">
                                        <asp:Button ID="Button2" runat="server" BackColor="#006600" Font-Bold="True" ForeColor="White" Height="36px" OnClick="Button1_Click" Text="Return to payment overview" Width="235px" />
                                    </td>
                                </tr>
                            </table>
                        </asp:Panel>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>