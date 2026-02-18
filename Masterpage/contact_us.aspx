<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="contact_us.aspx.cs" Inherits="Masterpage.contact_us" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <center>
        <h1>SMPT protocol</h1>
        <table>
            <tr>
                <td>
                    TO Mail:
                </td>
                <td>
                    <asp:TextBox ID="mailbox" runat="server"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td>
                    Subject:msg
                </td>
                <td>
                    <asp:TextBox ID="msg" runat="server" TextMode="MultiLine"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td>
                    body
                </td>
                <td>
                    <asp:TextBox ID="body" runat="server" TextMode="MultiLine"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>
                    fileupload
                </td>
                <td>
                    <asp:FileUpload ID="file" runat="server" />
                </td>
            </tr>

        </table>
        <asp:Button ID="send" Text="send" runat="server" OnClick="send_Click" />
        <asp:Label ID="lbl" runat="server"></asp:Label>
    </center>
</asp:Content>
