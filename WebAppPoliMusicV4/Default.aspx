<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebAppPoliMusicV4._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <section class="row" aria-labelledby="aspnetTitle">
            <h1 id="aspnetTitle">PoliMusic JimmyArias</h1>
            <p class="lead">Aplicación Web ASP.NET WebForms consumiendo WebService SOAP + XML (ASMX).</p>
            <p><a runat="server" href="~/Song" class="btn btn-primary btn-md">Ver Canciones (SOAP) &raquo;</a></p>
        </section>
    </main>
</asp:Content>
