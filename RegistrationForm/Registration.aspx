<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="RegistrationForm.Registration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>RegistrationForm</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Registration Form</h2>
            Name: <asp:TextBox ID="txtName" runat="server"></asp:TextBox><br /><br />
            Email: <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox><br /><br />
            Password: <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox><br /><br />
            Gender:<asp:RadioButtonList ID="rblGender" runat="server">
                <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
            </asp:RadioButtonList>
            <br />
            Department:
            <asp:DropDownList ID="ddlDepartment" runat="server">
                <asp:ListItem Text="--Select--" Value=""></asp:ListItem>
                <asp:ListItem Text="IT" Value="IT"></asp:ListItem>
                <asp:ListItem Text="HR" Value="HR"></asp:ListItem>
                <asp:ListItem Text="Finance" Value="Finance"></asp:ListItem>
            </asp:DropDownList>
            <br /><br />
            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
            <br /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
        </div>
           <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false"
                        DataKeyNames="Id"
                        OnRowEditing="gvUsers_RowEditing"
                        OnRowUpdating="gvUsers_RowUpdating"
                        OnRowCancelingEdit="gvUsers_RowCancelingEdit"
                        OnRowDeleting="gvUsers_RowDeleting">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="true" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" />
                <asp:BoundField DataField="Department" HeaderText="Department" />
                <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />
            </Columns>
         </asp:GridView>
    </form>
</body>
</html>