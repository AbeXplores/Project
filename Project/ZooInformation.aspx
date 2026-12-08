<%@ Page Language="C#" MaintainScrollPositionOnPostBack="true" AutoEventWireup="true" CodeBehind="ZooInformation.aspx.cs" Inherits="Project.ZooInformation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Zoo Information</title>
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

        .card-column {
            width: 50%;
            vertical-align: top;
            padding: 12px 15px;
        }

        .full-column {
            vertical-align: top;
            padding: 12px 15px;
        }

        .info-card {
            width: 100%;
            padding: 14px 18px;
            box-sizing: border-box;
            background-color: #FFFFFF;
        }

        .hours-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }

        .hours-table td {
            padding: 7px 4px;
            border-bottom: 1px solid #EEEEEE;
        }

        .zone-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }

        .zone-table td {
            width: 50%;
            vertical-align: top;
            padding: 10px 12px 10px 0;
        }

        .faq-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 6px;
        }

        .faq-table td {
            padding: 8px 4px;
            border-bottom: 1px solid #F0F0F0;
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
                    <asp:Label ID="lblInfo" runat="server" Font-Bold="True" Font-Size="28pt" Text="Zoo Information"></asp:Label>
                </td>
            </tr>

            <!-- Top Row: Navigation + Contact & Location + Opening Hours -->
            <tr>
                <td class="sidebar-cell">
                    <asp:Label ID="lblZooNavigation" runat="server" Font-Size="Small" ForeColor="#CCCCCC" Text="NAVIGATION"></asp:Label>
                    <br /><br />
                    <asp:Menu ID="Menu1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem NavigateUrl="~/MyOverview.aspx" Text="My Overview" Value="0"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Bookings.aspx" Text="Bookings" Value="1"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Payment.aspx" Text="Payment" Value="2"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ChatBot.aspx" Text="AI Chat"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/CheckIn.aspx" Text="Check - In" Value="3"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/Checkout.aspx" Text="Check Out"></asp:MenuItem>
                            <asp:MenuItem NavigateUrl="~/ZooInformation.aspx" Text="Zoo Information" Value="4"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BackColor="#669999" />
                        <StaticMenuItemStyle VerticalPadding="6px" />
                    </asp:Menu>
                </td>

                <td class="card-column">
                    <asp:Panel ID="pnlContactDetails" runat="server" BorderColor="#D6D6D6" BorderStyle="Solid" BorderWidth="2px" CssClass="info-card">
                        <asp:Label ID="Label19" runat="server" Font-Bold="True" Font-Size="Large" Text="ⓘ Contact &amp; Location"></asp:Label>
                        <br /><br />
                        <asp:Label ID="Label20" runat="server" Font-Bold="True" Text="📍 Address"></asp:Label>
                        <br />
                        <asp:Label ID="Label21" runat="server" Text="Lion Park Rd, Cato Ridge, KZN"></asp:Label>
                        <br /><br />
                        <asp:Label ID="Label22" runat="server" Font-Bold="True" Text="☎ Phone"></asp:Label>
                        <br />
                        <asp:Label ID="Label23" runat="server" Text="031 785 4708"></asp:Label>
                        <br /><br />
                        <asp:Label ID="Label24" runat="server" Font-Bold="True" Text="💬 WhatsApp"></asp:Label>
                        <br />
                        <asp:Label ID="Label31" runat="server" Text="083 267 0392 / 083 640 2641"></asp:Label>
                        <br /><br />
                        <asp:Label ID="Label32" runat="server" Font-Bold="True" Text="✉ Email"></asp:Label>
                        <br />
                        <asp:Label ID="Label33" runat="server" Text="admin@natalzoo.co.za"></asp:Label>
                    </asp:Panel>
                </td>

                <td class="card-column">
                    <asp:Panel ID="pnlOpeningHours" runat="server" BorderColor="#D6D6D6" BorderStyle="Solid" BorderWidth="2px" CssClass="info-card">
                        <asp:Label ID="Label25" runat="server" Font-Bold="True" Font-Size="Large" Text="◷ Opening Hours"></asp:Label>
                        <table class="hours-table">
                            <tr>
                                <td><asp:Label ID="Label36" runat="server" Font-Bold="True" Text="Monday - Thursday"></asp:Label></td>
                                <td><asp:Label ID="Label39" runat="server" Text="8:00 - 17:00"></asp:Label></td>
                            </tr>
                            <tr>
                                <td><asp:Label ID="Label37" runat="server" Font-Bold="True" Text="Friday - Sunday"></asp:Label></td>
                                <td><asp:Label ID="Label40" runat="server" Text="8:00 - 18:30"></asp:Label></td>
                            </tr>
                            <tr>
                                <td><asp:Label ID="Label38" runat="server" Font-Bold="True" Text="Public Holidays"></asp:Label></td>
                                <td><asp:Label ID="Label41" runat="server" Text="8:00 - 16:00"></asp:Label></td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Middle Row: Profile Menu + Zone Overview -->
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

                <td class="full-column" colspan="2">
                    <asp:Panel ID="pnlEvents" runat="server" BorderColor="#D6D6D6" BorderStyle="Solid" BorderWidth="2px" CssClass="info-card">
                        <asp:Label ID="Label35" runat="server" Font-Bold="True" Font-Size="Large" Text="Zone Overview"></asp:Label>
                        <table class="zone-table">
                            <tr>
                                <td>
                                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Text="Savannah Safari Zone"></asp:Label>
                                    <br />
                                    <asp:Label ID="Label2" runat="server">Lions, Giraffes, Zebras, Wildebeest</asp:Label>
                                    <br />
                                    <asp:Label ID="Label3" runat="server" ForeColor="#555555">Gate 3 – East Entrance</asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label10" runat="server" Font-Bold="True">Reptile House</asp:Label>
                                    <br />
                                    <asp:Label ID="Label11" runat="server">Crocodiles, Pythons, Chameleons, Tortoises</asp:Label>
                                    <br />
                                    <asp:Label ID="Label12" runat="server" ForeColor="#555555">Zone B – Central</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label4" runat="server" Font-Bold="True">Aviary &amp; Bird Park</asp:Label>
                                    <br />
                                    <asp:Label ID="Label5" runat="server">200+ bird species, Flamingos, Eagles</asp:Label>
                                    <br />
                                    <asp:Label ID="Label6" runat="server" ForeColor="#555555">North Wing – Gate 2</asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label13" runat="server" Font-Bold="True">Elephant Sanctuary</asp:Label>
                                    <br />
                                    <asp:Label ID="Label14" runat="server">African Elephants, Rhinos, Hippos</asp:Label>
                                    <br />
                                    <asp:Label ID="Label15" runat="server" ForeColor="#555555">Zone D – West</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label7" runat="server" Font-Bold="True">Aquatic World</asp:Label>
                                    <br />
                                    <asp:Label ID="Label8" runat="server">Sharks, Rays, Tropical Fish, Penguins</asp:Label>
                                    <br />
                                    <asp:Label ID="Label9" runat="server" ForeColor="#555555">Zone E – South</asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label16" runat="server" Font-Bold="True">Children's Petting Zoo</asp:Label>
                                    <br />
                                    <asp:Label ID="Label17" runat="server">Goats, Rabbits, Deer, Ponies</asp:Label>
                                    <br />
                                    <asp:Label ID="Label18" runat="server" ForeColor="#555555">Education Center</asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>

            <!-- Bottom Row: Sign Out Menu + Visitor FAQs -->
            <tr>
                <td class="sidebar-footer">
                    <asp:Menu ID="Menu3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Width="100%">
                        <Items>
                            <asp:MenuItem Text="Sign Out" NavigateUrl="~/Default.aspx"></asp:MenuItem>
                        </Items>
                        <StaticHoverStyle BorderColor="#669999" />
                    </asp:Menu>
                </td>

                <td class="full-column" colspan="2">
                    <asp:Panel ID="pnlFaq" runat="server" BorderColor="#D6D6D6" BorderStyle="Solid" BorderWidth="2px" CssClass="info-card">
                        <asp:Label ID="Label34" runat="server" Font-Bold="True" Font-Size="Large" Text="Visitor FAQs"></asp:Label>
                        <table class="faq-table">
                            <tr>
                                <td>
                                    <asp:LinkButton ID="btnFaq1" runat="server" Font-Bold="True" OnClick="btnFaq1_Click">What should I bring for my visit?</asp:LinkButton>
                                    <br />
                                    <asp:Label ID="lblFaq1" runat="server" Text="Comfortable walking shoes, sunscreen, a hat, and a water bottle. Photography is welcome in all zones. Tripods require a special permit." Visible="False"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:LinkButton ID="btnFaq2" runat="server" Font-Bold="True" OnClick="btnFaq2_Click">Can I bring food and drinks?</asp:LinkButton>
                                    <br />
                                    <asp:Label ID="lblFaq2" runat="server" Text="Outside food is allowed in designated picnic areas. No food is permitted inside animal enclosures. We have 3 cafeterias and 5 snack kiosks on-site."></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:LinkButton ID="btnFaq3" runat="server" Font-Bold="True" OnClick="btnFaq3_Click">Does the zoo accommodate people with mobility impairment?</asp:LinkButton>
                                    <br />
                                    <asp:Label ID="lblFaq3" runat="server" Text="Yes, all our main pathways are wheelchair accessible. Wheelchairs are available at the main entrance (Gate 1) at no extra charge."></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:LinkButton ID="btnFaq4" runat="server" Font-Bold="True" OnClick="btnFaq4_Click">How do I check in on the day of my visit?</asp:LinkButton>
                                    <br />
                                    <asp:Label ID="lblFaq4" runat="server" Text="Present your booking reference code or ticket QR code at the designated gate. Check-in opens 1 hour before your event start time."></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:LinkButton ID="btnFaq5" runat="server" Font-Bold="True" OnClick="btnFaq5_Click">What is the cancellation policy?</asp:LinkButton>
                                    <br />
                                    <asp:Label ID="lblFaq5" runat="server" Text="Full refund for cancellations made 48+ hours before the event. 50% refund for 24 – 48 hours. No refund within 24 hours of the event."></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </asp:Panel>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>