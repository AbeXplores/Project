<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CardDetails.aspx.cs" Inherits="Project.CardDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #00CC66">
<head runat="server">
    <title>Card Details</title>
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

        .form-section {
            text-align: center;
            vertical-align: top;
            padding: 15px;
        }

        .form-box {
            width: 480px;
            max-width: 95%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 24px 28px;
            text-align: left;
            border-radius: 6px;
            box-sizing: border-box;
        }

        /* Compact styling for neat, small inputs */
        .compact-input {
            width: 220px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-amount {
            width: 130px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .card-num-input {
            width: 195px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .expiry-input {
            width: 75px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .cvv-input {
            width: 70px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="header-section">
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt" Text="Card Details"></asp:Label>
                </td>
            </tr>

            <!-- Centered Card Details Form Row -->
            <tr>
                <td class="form-section">
                    <div class="form-box">
                        <asp:Label ID="lblSubheading" runat="server" Font-Bold="True" Font-Size="Large" Text="Payment Information"></asp:Label>
                        <table style="width: 100%; border-spacing: 0 8px; margin-top: 10px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblAmountPay" runat="server" Font-Bold="True" Text="Amount to pay:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtAmountPay" runat="server" ReadOnly="True" CssClass="compact-amount"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCardholderName" runat="server" Font-Bold="True" Text="Cardholder name:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtCardholderName" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtCardholderName" ErrorMessage="Please enter name!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtCardholderName" ErrorMessage="Name must only contain letters." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[A-Za-z ]+$" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCardholderSurname" runat="server" Font-Bold="True" Text="Cardholder surname:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtCardholderSurname" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtCardholderSurname" ErrorMessage="Please enter surname!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtCardholderSurname" ErrorMessage="Surname must only contain letters." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[A-Za-z ]+$" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Panel ID="Panel1" runat="server" Width="100%">
                                        <table style="width: 100%; border-collapse: collapse;">
                                            <tr>
                                                <td style="padding-bottom: 4px;">
                                                    <asp:Label ID="lblCardNumber" runat="server" Font-Bold="True" Text="Card number:"></asp:Label>
                                                </td>
                                                <td style="padding-bottom: 4px;">
                                                    <asp:Label ID="lblExpiryDate" runat="server" Font-Bold="True" Text="Expiry date:"></asp:Label>
                                                </td>
                                                <td style="padding-bottom: 4px;">
                                                    <asp:Label ID="lblCVV" runat="server" Font-Bold="True" Text="CVV:"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="vertical-align: top; padding-right: 8px;">
                                                    <asp:TextBox ID="txtCardNumber" runat="server" Placeholder="XXXX XXXX XXXX XXXX" CssClass="card-num-input"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtCardNumber" ErrorMessage="*" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtCardNumber" ErrorMessage="Card number must only contain numbers." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[0-9]+$" Display="Dynamic"></asp:RegularExpressionValidator>
                                                </td>
                                                <td style="vertical-align: top; padding-right: 8px;">
                                                    <asp:TextBox ID="txtExpiryDate" runat="server" Placeholder="MM/YY" CssClass="expiry-input"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtExpiryDate" ErrorMessage="*" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Expiry date must be in MM/YY format." ControlToValidate="txtExpiryDate" Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[0-9]{2}/[0-9]{2}$" Display="Dynamic"></asp:RegularExpressionValidator>
                                                </td>
                                                <td style="vertical-align: top;">
                                                    <asp:TextBox ID="txtCVV" runat="server" OnTextChanged="txtCVV_TextChanged" Placeholder="XXXX" CssClass="cvv-input"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtCVV" ErrorMessage="*" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ControlToValidate="txtCVV" ErrorMessage="CVV must contain 3 or 4 digits." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[0-9]{3,4}$" Display="Dynamic"></asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </asp:Panel>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 12px;">
                                    <asp:Button ID="btnPay" runat="server" BackColor="#006600" Font-Bold="True" ForeColor="White" Height="36px" OnClick="btnPay_Click" Text="Pay" Width="125px" />
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>