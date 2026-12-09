<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" MasterPageFile="~/Site.master" %>

<asp:Content ID="HeadContentPage" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContentPage" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Input Form -->
    <div class="card">

        <!-- Personal Details -->
        <div class="section-header">
            <h2>Personal Details</h2>
            <p>Enter personal information below.</p>
            <asp:Label ID="lblFormMode" runat="server" CssClass="form-mode" Visible="false"></asp:Label>
        </div>

        <div class="form-grid">

            <!-- First Name -->
            <div class="form-group">
                <label for="txtFirstName">First Name</label>
                <asp:TextBox ID="txtFirstName" runat="server"
                    CssClass="input-field"
                    MaxLength="100"
                    placeholder="Enter first name"
                    oninput="this.value=this.value.replace(/[^a-zA-Z ]/g,'');">
                </asp:TextBox>
                <asp:Label ID="Label1" runat="server" CssClass="field-hint"
                    Text="Letters only. Numbers and special characters are not allowed.">
                </asp:Label>
            </div>

            <!-- Middle Name -->
            <div class="form-group">
                <label for="txtMiddleName">Middle Name (Optional)</label>
                <asp:TextBox ID="txtMiddleName" runat="server"
                    CssClass="input-field"
                    MaxLength="100"
                    placeholder="Enter middle name"
                    oninput="this.value=this.value.replace(/[^a-zA-Z ]/g,'');">
                </asp:TextBox>
                <asp:Label ID="Label2" runat="server" CssClass="field-hint"
                    Text="Optional. Letters only.">
                </asp:Label>
            </div>

            <!-- Last Name -->
            <div class="form-group">
                <label for="txtLastName">Last Name</label>
                <asp:TextBox ID="txtLastName" runat="server"
                    CssClass="input-field"
                    MaxLength="100"
                    placeholder="Enter last name"
                    oninput="this.value=this.value.replace(/[^a-zA-Z ]/g,'');">
                </asp:TextBox>
                <asp:Label ID="Label3" runat="server" CssClass="field-hint"
                    Text="Letters only. Numbers and special characters are not allowed.">
                </asp:Label>
            </div>

            <!-- Display Name -->
            <div class="form-group">
                <label for="txtDisplayName">Display Name</label>
                <asp:TextBox ID="txtDisplayName" runat="server"
                    CssClass="input-field"
                    MaxLength="100"
                    placeholder="Enter display name"
                    oninput="this.value=this.value.replace(/[^a-zA-Z ]/g,'');">
                </asp:TextBox>
                <asp:Label ID="Label4" runat="server" CssClass="field-hint"
                    Text="Letters only. Numbers and special characters are not allowed.">
                </asp:Label>
            </div>

            <!-- Date of Birth -->
            <div class="form-group">
                <label for="txtBirthDate">Date of Birth</label>
                <asp:TextBox ID="txtBirthDate" runat="server"
                    CssClass="input-field">
                </asp:TextBox>
                <asp:Label ID="lblBirthDateHelp" runat="server" CssClass="field-hint"
                    Text="Select a valid date from 1900 up to today.">
                </asp:Label>
            </div>

            <!-- Gender -->
            <div class="form-group">
                <label>Gender</label>
                <asp:RadioButtonList ID="rblGender" runat="server"
                    CssClass="radio-list"
                    RepeatDirection="Horizontal">
                    <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                    <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Civil Status -->
            <div class="form-group">
                <label for="ddlCivilStatus">Civil Status</label>
                <asp:DropDownList ID="ddlCivilStatus" runat="server"
                    CssClass="input-field">
                    <asp:ListItem Text="Select Civil Status" Value=""></asp:ListItem>
                    <asp:ListItem Text="Single" Value="Single"></asp:ListItem>
                    <asp:ListItem Text="Married" Value="Married"></asp:ListItem>
                    <asp:ListItem Text="Widowed" Value="Widowed"></asp:ListItem>
                    <asp:ListItem Text="Divorced" Value="Divorced"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Nationality -->
            <div class="form-group">
                <label for="txtNationality">Nationality</label>
                <asp:TextBox ID="txtNationality" runat="server"
                    CssClass="input-field"
                    MaxLength="100"
                    placeholder="Enter nationality">
                </asp:TextBox>
            </div>

            <!-- Place of Birth -->
            <div class="form-group">
                <label for="txtPlaceOfBirth">Place of Birth</label>
                <asp:TextBox ID="txtPlaceOfBirth" runat="server"
                    CssClass="input-field"
                    MaxLength="255"
                    placeholder="Enter place of birth">
                </asp:TextBox>
            </div>

        </div>

        <!-- Contact Information -->
        <div class="section-header">
            <h2>Contact Information</h2>
            <p>Enter your contact details and current address.</p>
        </div>

        <div class="form-grid">

            <!-- Email -->
            <div class="form-group">
                <label for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="input-field"
                    MaxLength="255"
                    placeholder="example@gmail.com">
                </asp:TextBox>
                <asp:Label ID="Label5" runat="server" CssClass="field-hint"
                    Text="Example: username@gmail.com">
                </asp:Label>
            </div>

            <!-- Contact Number -->
            <div class="form-group">
                <label for="txtContact">Contact Number</label>
                <asp:TextBox ID="txtContact" runat="server"
                    CssClass="input-field"
                    MaxLength="11"
                    placeholder="Enter contact number"
                    oninput="this.value=this.value.replace(/[^0-9]/g,'');">
                </asp:TextBox>
                <asp:Label ID="lblContactHelp" runat="server"
                    CssClass="field-hint"
                    Text="Example: 09238987007 (11 digits, starts with 09)">
                </asp:Label>
            </div>

            <!-- Home Address -->
            <div class="form-group full-width">
                <label for="txtAddress">Home Address</label>
                <asp:TextBox ID="txtAddress" runat="server"
                    CssClass="input-field"
                    TextMode="MultiLine"
                    Rows="3"
                    placeholder="Enter complete home address">
                </asp:TextBox>
            </div>

        </div>

        <!-- Emergency Contact Information -->
        <div class="section-header">
            <h2>Emergency Contact Information</h2>
            <p>Provide someone we can contact in case of an emergency.</p>
        </div>

        <div class="form-grid">

            <!-- Emergency Name -->
            <div class="form-group">
                <label for="txtEmergencyName">Emergency Name</label>
                <asp:TextBox ID="txtEmergencyName" runat="server"
                    CssClass="input-field"
                    MaxLength="200"
                    placeholder="Enter emergency contact name"
                    oninput="this.value=this.value.replace(/[^a-zA-Z ]/g,'');">
                </asp:TextBox>
                <asp:Label ID="Label6" runat="server" CssClass="field-hint"
                    Text="Enter the full name of your emergency contact.">
                </asp:Label>
            </div>

            <!-- Emergency Contact Number -->
            <div class="form-group">
                <label for="txtEmergencyContact">Emergency Contact Number</label>
                <asp:TextBox ID="txtEmergencyContact" runat="server"
                    CssClass="input-field"
                    MaxLength="11"
                    placeholder="Enter emergency contact number"
                    oninput="this.value=this.value.replace(/[^0-9]/g,'');">
                </asp:TextBox>
                <asp:Label ID="lblEmergencyContactHelp" runat="server"
                    CssClass="field-hint"
                    Text="Example: 09238987007 (11 digits, starts with 09)">
                </asp:Label>
            </div>

        </div>

        <!-- Form Buttons -->
        <div class="form-actions">
            <asp:Button ID="btnCancelEdit" runat="server"
                Text="Cancel Edit"
                CssClass="btn btn-secondary"
                Visible="false"
                CausesValidation="false" />

            <asp:Button ID="btnClear" runat="server"
                Text="Clear"
                CssClass="btn btn-secondary"
                CausesValidation="false" />

            <asp:Button ID="btnSubmit" runat="server"
                Text="Save Information"
                CssClass="btn btn-primary"
                CausesValidation="false" />
        </div>

    </div>

    <!-- Records Table -->
    <div class="card records-card">

        <div class="section-header">
            <h2>Personal Information Records</h2>
            <p>View the list of personal information records.</p>
        </div>

        <div class="table-container">

            <asp:GridView ID="gvRecords" runat="server"
                CssClass="records-table"
                AutoGenerateColumns="False"
                GridLines="None"
                EmptyDataText="No personal information records available."
                Width="100%"
                DataKeyNames="ID"
                OnRowCommand="gvRecords_RowCommand">

                <Columns>

                    <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                    <asp:BoundField DataField="MiddleName" HeaderText="Middle Name" />
                    <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                    <asp:BoundField DataField="DisplayName" HeaderText="Display Name" />

                    <asp:BoundField DataField="BirthDate"
                        HeaderText="Birth Date"
                        DataFormatString="{0:yyyy-MM-dd}" />

                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                    <asp:BoundField DataField="CivilStatus" HeaderText="Civil Status" />

                    <asp:BoundField DataField="Nationality" HeaderText="Nationality" />
                    <asp:BoundField DataField="PlaceOfBirth" HeaderText="Place of Birth" />

                    <asp:BoundField DataField="Email" HeaderText="Email Address" />
                    <asp:BoundField DataField="Contact" HeaderText="Contact Number" />
                    <asp:BoundField DataField="Address" HeaderText="Home Address" />

                    <asp:BoundField DataField="EmergencyName" HeaderText="Emergency Name" />
                    <asp:BoundField DataField="EmergencyContact" HeaderText="Emergency Contact" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server"
                                Text="Edit"
                                CssClass="btn-edit"
                                CommandName="EditRecord"
                                CommandArgument='<%# Eval("ID") %>'
                                CausesValidation="false" />
                            <asp:LinkButton ID="btnDelete" runat="server"
                                Text="Delete"
                                CssClass="btn-delete"
                                CommandName="DeleteRecord"
                                CommandArgument='<%# Eval("ID") %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to delete this record?');" />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>
    </div>

</asp:Content>

<asp:Content ID="ScriptsContentPage" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
