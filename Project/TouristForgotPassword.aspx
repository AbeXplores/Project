<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TouristForgotPassword.aspx.cs" Inherits="Project.TouristForgotPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #00CC66">
<head runat="server">
    <title>Reset Password</title>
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
            width: 420px;
            max-width: 95%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 24px 28px;
            text-align: left;
            border-radius: 6px;
            box-sizing: border-box;
        }

        /* Compact styling for neat, small text fields */
        .compact-input {
            width: 220px !important;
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
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt" Text="Reset password"></asp:Label>
                </td>
            </tr>

            <!-- Centered Reset Password Card Row -->
            <tr>
                <td class="form-section">
                    <div class="form-box">
                        <asp:Panel ID="pnlResetPassword" runat="server" GroupingText="Reset Password" Width="100%">
                            <table style="width: 100%; border-spacing: 0 8px;">
                                <tr>
                                    <td>
                                        <asp:Label ID="lblEmailAddress" runat="server" Font-Bold="True" Text="Email address:"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtEmailAddress" runat="server" CssClass="compact-input"></asp:TextBox>
                                        <br />
                                        <asp:Label ID="lblEmailNoExists" runat="server" Font-Bold="True" ForeColor="#FF3300"></asp:Label>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtEmailAddress" ErrorMessage="Please enter your email!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtEmailAddress" ErrorMessage="Please enter correct format email!" Font-Bold="True" ForeColor="#FF3300" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic"></asp:RegularExpressionValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="lblNewPassword" runat="server" Font-Bold="True" Text="New password:"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="compact-input"></asp:TextBox>
                                        <br />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtNewPassword" ErrorMessage="Please enter your new password!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="lblConfirmPassword" runat="server" Font-Bold="True" Text="Confirm password:"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="compact-input"></asp:TextBox>
                                        <br />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm your password!" Font-Bold="True" ForeColor="#FF3300" Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:Label ID="lblOutputPasswords" runat="server" Font-Bold="True" ForeColor="#FF3300"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 10px;">
                                        <asp:Button ID="btnDone" runat="server" BackColor="#006600" Font-Bold="True" ForeColor="White" Height="34px" Text="Done" Width="125px" OnClick="btnDone_Click" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="lblOutput" runat="server" Font-Bold="True"></asp:Label>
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