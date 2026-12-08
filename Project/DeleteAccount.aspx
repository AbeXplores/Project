<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteAccount.aspx.cs" Inherits="Project.DeleteAccount" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Profile - Account Deletion</title>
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

        .content-cell {
            vertical-align: top;
            padding: 25px;
        }

        .confirmation-box {
            max-width: 650px;
            width: 100%;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="My Profile"></asp:Label>
                </td>
            </tr>

            <!-- Main Content Row -->
            <tr>
                <!-- Left Sidebar -->
                <td class="sidebar-cell">
                </td>

                <!-- Account Deletion Confirmation Area -->
                <td class="content-cell">
                    <div class="confirmation-box">
                        <asp:Panel ID="Panel1" runat="server" GroupingText="Account Deletion" Width="100%">
                            <table style="width: 100%; border-spacing: 0 12px; padding: 10px;">
                                <tr>
                                    <td>
                                        <asp:Label ID="lblDeleteInfo0" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Account Deletion"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="lblQuestion" runat="server" ForeColor="#666666" Font-Size="Medium" Text="This will permanently remove the account and all data associated with this account. This cannot be undone, do you still want to proceed?"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding-top: 12px;">
                                        <asp:Button ID="btnBack" runat="server" BackColor="#009900" Font-Bold="True" ForeColor="White" Height="36px" Text="Back" Width="120px" OnClick="btnBack_Click" />
                                        &nbsp;&nbsp;&nbsp;
                                        <asp:Button ID="btnProceed" runat="server" BackColor="#CC0000" Font-Bold="True" ForeColor="White" Height="36px" Text="Proceed To Delete" Width="180px" OnClick="btnProceed_Click1" />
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