<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Project.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #00CC66">
<head runat="server">
    <title>Zoo Information Management System - Login</title>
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
            padding: 30px 15px 10px 15px;
            vertical-align: top;
        }

        .login-section {
            text-align: center;
            vertical-align: top;
            padding: 20px;
        }

        .login-box {
            width: 360px;
            max-width: 95%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 20px 25px;
            text-align: left;
            border-radius: 6px;
        }

        /* Compact styling for neat, small text fields */
        .compact-input {
            width: 100%;
            max-width: 280px;
            height: 28px;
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
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt" Text="Zoo Information Management System"></asp:Label>
                    <br /><br />
                    <asp:Label ID="lblSubheading" runat="server" Font-Size="14pt" Text="Welcome to ZooInfo System, Proceed to Login or Sign up"></asp:Label>
                </td>
            </tr>

            <!-- Centered Login Card Row -->
            <tr>
                <td class="login-section">
                    <div class="login-box">
                        <asp:Panel ID="pnlLogin" runat="server" GroupingText="Login" Width="100%">
                            <table style="width: 100%; border-spacing: 0 8px;">
                                <tr>
                                    <td>
                                        <asp:Label ID="lblEmail" runat="server" Text="Email:"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="compact-input"></asp:TextBox>
                                        <br />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter your email" Font-Size="Small" ForeColor="Red" ValidationGroup="btnLoginValid" Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email address, please enter valid email" Font-Size="Small" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="btnLoginValid" Display="Dynamic"></asp:RegularExpressionValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 6px;">
                                        <asp:Label ID="lblPassword" runat="server" Text="Password:"></asp:Label>
                                        <br />
                                        <asp:TextBox ID="txtPassword" runat="server" OnTextChanged="txtPassword_TextChanged" TextMode="Password" CssClass="compact-input"></asp:TextBox>
                                        <br />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtPassword" ErrorMessage="Please enter password" Font-Size="Small" ForeColor="Red" ValidationGroup="btnLoginValid" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 12px;">
                                        <asp:Button ID="btnLoginValid" runat="server" OnClick="btnLoginValid_Click" Text="Login" Width="160px" Height="34px" BackColor="#006600" Font-Bold="True" ForeColor="White" ValidationGroup="btnLoginValid" />
                                        <br /><br />
                                        <asp:Label ID="lblInvalid" runat="server" ForeColor="Red"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 8px;">
                                        <asp:Label ID="lblAccount" runat="server" ForeColor="#666666" Text="Don't have an account?"></asp:Label>
                                        &nbsp;<asp:LinkButton ID="lbtnSignUp" runat="server" CausesValidation="false" OnClick="lbtnSignUp_Click">Sign Up</asp:LinkButton>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 4px;">
                                        <asp:LinkButton ID="lbtnForgotPassword" runat="server" CausesValidation="false" OnClick="lbtnForgotPassword_Click">Forgot Password?</asp:LinkButton>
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