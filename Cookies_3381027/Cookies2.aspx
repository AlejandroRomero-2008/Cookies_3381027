<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cookies2.aspx.cs" Inherits="Cookies_3381027.Cookies2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>

    <style>
        body {
            font-family: 'Times New Roman', Times, serif; 
            background-color: #f4f6f8; 
            padding: 20px;
        }
        .form-container {
            border: 1px dotted #999;
            padding: 15px;
            width: 380px; /* Lo hice un poquito más ancho para que quepa bien el texto nuevo */
            background-color: white;
        }
        .form-group {
            margin-bottom: 5px;
        }
        .title-label {
            display: inline-block;
            width: 140px; /* Ajustado para los textos más largos */
            vertical-align: top;
        }
        .buttons-container {
            margin-top: 15px;
            border-top: 1px dotted #999;
            padding-top: 10px;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            
            <h3 style="margin-top: 0; margin-bottom: 10px;">Confirm Product</h3>
            
            <div class="form-group">
                <asp:Label ID="lblTitleCategory" runat="server" Text="Category" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblCategory" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleSupplier" runat="server" Text="Supplier" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblSupplier" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleProduct" runat="server" Text="Product" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblProduct" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleDescription" runat="server" Text="Description" CssClass="title-label"></asp:Label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="2" Width="150px"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleImage" runat="server" Text="Image" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblImage" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitlePrice" runat="server" Text="Price" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblPrice" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleNumberInStock" runat="server" Text="Number in Stock" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblNumberInStock" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleNumberOnOrder" runat="server" Text="Number in Order" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblNumberOnOrder" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleReorderLevel" runat="server" Text="Reorder Level" CssClass="title-label"></asp:Label>
                <asp:Label ID="lblReorderLevel" runat="server" Text="Label"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleValueInStock" runat="server" Text="Value in Stock" CssClass="title-label" Font-Bold="true"></asp:Label>
                <asp:Label ID="lblValueInStock" runat="server" Text="Label" ForeColor="Green"></asp:Label>
            </div>

            <div class="form-group">
                <asp:Label ID="lblTitleValueOnOrder" runat="server" Text="Value on Order" CssClass="title-label" Font-Bold="true"></asp:Label>
                <asp:Label ID="lblValueOnOrder" runat="server" Text="Label" ForeColor="Green"></asp:Label>
            </div>
            <div class="buttons-container">
                <asp:Button ID="btnSave" runat="server" Text="Save" />
                <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" />
            </div>

        </div>
    </form>
</body>
</html>
