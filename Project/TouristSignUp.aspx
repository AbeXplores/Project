<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TouristSignUp.aspx.cs" Inherits="Project.TouristSignUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" style="background-color: #00CC66">
<head runat="server">
    <title>Sign Up</title>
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

        .form-column {
            width: 55%;
            vertical-align: top;
            padding: 15px 20px;
        }

        .status-column {
            width: 45%;
            vertical-align: top;
            padding: 15px 20px;
        }

        .form-box {
            width: 460px;
            max-width: 100%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 22px 26px;
            text-align: left;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .confirmation-box {
            width: 400px;
            max-width: 100%;
            margin: 0 auto;
            background-color: #FFFFFF;
            padding: 20px 24px;
            text-align: left;
            border-radius: 6px;
            box-sizing: border-box;
        }

        /* Compact styling for neat, small inputs and dropdowns */
        .compact-input {
            width: 220px !important;
            max-width: 100%;
            height: 25px;
            box-sizing: border-box;
        }

        .compact-dropdown {
            width: 226px !important;
            max-width: 100%;
            height: 30px;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="main-table">
            <!-- Header Row -->
            <tr>
                <td class="header-section" colspan="2">
                    <asp:Label ID="lblHeading" runat="server" Font-Bold="True" Font-Size="30pt" Text="Sign Up"></asp:Label>
                </td>
            </tr>

            <!-- Form & Confirmation Row -->
            <tr>
                <!-- Left Registration Form Column -->
                <td class="form-column">
                    <div class="form-box">
                        <asp:Label ID="lblSubheading" runat="server" Font-Bold="True" Font-Size="Large" Text="Enter details"></asp:Label>
                        <table style="width: 100%; border-spacing: 0 8px; margin-top: 8px;">
                            <tr>
                                <td>
                                    <asp:Label ID="lblName" runat="server" Font-Bold="True" Text="Name:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtName" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName" ErrorMessage="Please enter your name!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtName" ErrorMessage="Name must only contain letters." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[A-Za-z ]+$" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblSurname" runat="server" Font-Bold="True" Text="Surname:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtSurname" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtSurname" ErrorMessage="Please enter your surname!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtSurname" ErrorMessage="Surname must only contain letters." Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[A-Za-z ]+$" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblEmail" runat="server" Font-Bold="True" Text="Email:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter your email!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email address, please enter valid email" Font-Bold="True" ForeColor="#FF3300" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RegularExpressionValidator>
                                    <asp:Label ID="lblOutput" runat="server" Font-Bold="True" ForeColor="#FF3300"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblCountry" runat="server" Font-Bold="True" Text="Country of Origin:"></asp:Label>
                                    <br />
                                    <asp:DropDownList ID="ddlCountry" runat="server" CssClass="compact-dropdown">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="ddlCountry" ErrorMessage="Please choose your country!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPhoneNumber" runat="server" Font-Bold="True" Text="Phone Number:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPhoneNumber" runat="server" TextMode="Number" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Please enter your phone number!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Phone number must only contain numbers" Font-Bold="True" ForeColor="#FF3300" ValidationExpression="^[0-9]{1,15}$" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RegularExpressionValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Invalid number, your phone number must be 10 - 13 digits" Font-Size="Small" ForeColor="Red" ValidationExpression="^\d{10,13}$" Font-Bold="True" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RegularExpressionValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="lblPassword" runat="server" Font-Bold="True" Text="Password:"></asp:Label>
                                    <br />
                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="compact-input"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtPassword" ErrorMessage="Please enter your password!" Font-Bold="True" ForeColor="#FF3300" ValidationGroup="btnSignUp" Display="Dynamic"></asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 10px;">
                                    <asp:Button ID="btnSignUp" runat="server" BackColor="#006600" Font-Bold="True" ForeColor="White" Height="34px" Text="Sign Up" Width="150px" OnClick="btnSignUp_Click" ValidationGroup="btnSignUp" />
                                </td>
                            </tr>
                            <tr>
                                <td style="padding-top: 6px;">
                                    <asp:Label ID="lblAlreadyHaveAccount" runat="server" Text="Already have an account?"></asp:Label>
                                    &nbsp;&nbsp;
                                    <asp:LinkButton ID="lbtnHaveAnAccount" runat="server" CausesValidation="false" OnClick="lbtnHaveAnAccount_Click">Login</asp:LinkButton>
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>

                <!-- Right Confirmation Panel Column -->
                <td class="status-column">
                    <div class="confirmation-box">
                        <asp:Panel ID="Panel1" runat="server" GroupingText="Successful Sign up" Visible="False" Width="100%">
                            <div style="padding: 12px 6px;">
                                <asp:Label ID="lblTouristID0" runat="server" Font-Size="Large" Text="You have successfully signed up, you can proceed to log in."></asp:Label>
                                <br /><br />
                                <asp:Label ID="lblTouristID" runat="server" Font-Bold="True" Font-Size="Large" Text="Tourist ID:"></asp:Label>
                                &nbsp;
                                <asp:Label ID="lblTouristIDDisplay" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="#006600"></asp:Label>
                            </div>
                        </asp:Panel>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>