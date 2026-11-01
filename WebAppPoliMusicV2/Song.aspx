<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV2.Song" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Catálogo de Canciones</title>
    <link href="css/spotify-blue.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- ================= NAVBAR SUPERIOR ESTILO SPOTIFY ================= -->
        <header class="spotify-navbar">
            <div class="brand">
                <div class="brand-logo-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M12 3v10.55c-.59-.34-1.27-.55-2-.55-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4V7h4V3h-6z"/>
                    </svg>
                </div>
                <div>
                    <div class="brand-title">PoliMusic</div>
                    <div class="brand-subtitle">Stream & Audio Hub</div>
                </div>
            </div>

            <!-- Área de usuario autenticado y logout -->
            <div class="nav-user-area">
                <div class="user-profile-badge">
                    <asp:Image ID="imgUserAvatar" runat="server" CssClass="user-avatar" AlternateText="Avatar" />
                    <div class="user-info">
                        <asp:Label ID="lblUserName" runat="server" CssClass="user-name-text">Usuario</asp:Label>
                        <asp:Label ID="lblUserRole" runat="server" CssClass="user-role-badge">Rol</asp:Label>
                    </div>
                </div>

                <!-- Link obligatorio para cerrar la sesión -->
                <asp:HyperLink ID="lnkLogout" runat="server" NavigateUrl="Logout.aspx" CssClass="btn-logout" ToolTip="Cerrar sesión actual">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                        <polyline points="16 17 21 12 16 7"></polyline>
                        <line x1="21" y1="12" x2="9" y2="12"></line>
                    </svg>
                    Cerrar Sesión
                </asp:HyperLink>
            </div>
        </header>

        <!-- ================= CONTENEDOR PRINCIPAL ================= -->
        <main class="main-wrapper">

            <!-- ================= TARJETAS DE ESTADÍSTICAS ================= -->
            <section class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M9 18V5l12-2v13"></path><circle cx="6" cy="18" r="3"></circle><circle cx="18" cy="16" r="3"></circle>
                        </svg>
                    </div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblTotalSongs" runat="server">0</asp:Label></div>
                        <div class="stat-label">Canciones en catálogo</div>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polygon points="5 3 19 12 5 21 5 3"></polygon>
                        </svg>
                    </div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblTotalPlays" runat="server">0</asp:Label></div>
                        <div class="stat-label">Reproducciones totales</div>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle>
                        </svg>
                    </div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblUserSession" runat="server">En línea</asp:Label></div>
                        <div class="stat-label">Usuario Conectado</div>
                    </div>
                </div>
            </section>

            <!-- ================= BARRA DE HERRAMIENTAS Y ACCIONES ================= -->
            <section class="toolbar-section">
                <div class="search-box-wrapper">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Buscar por título de canción..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Buscar" OnClick="BtnSearch_Click" CssClass="btn-search" />
                    <asp:Button ID="btnClearSearch" runat="server" Text="Limpiar" OnClick="BtnClearSearch_Click" CssClass="btn-clear" />
                </div>

                <div>
                    <asp:Button ID="btnToggleForm" runat="server" Text="+ Nueva Canción" OnClick="BtnToggleForm_Click" CssClass="btn-primary-blue" />
                </div>
            </section>

            <!-- Mensaje Global de alerta -->
            <asp:Label ID="lblGlobalMessage" runat="server" Visible="false"></asp:Label>

            <!-- ================= FORMULARIO MODAL/PANEL (CREAR / EDITAR) ================= -->
            <asp:Panel ID="pnlSongForm" runat="server" Visible="false" CssClass="form-panel-card">
                <div class="form-header">
                    <div class="form-header-title">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                        </svg>
                        <asp:Label ID="lblFormTitle" runat="server" Text="Nueva Canción"></asp:Label>
                    </div>
                </div>

                <asp:HiddenField ID="hfSongId" runat="server" Value="0" />

                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">Nombre de la Canción *</label>
                        <asp:TextBox ID="txtSongName" runat="server" CssClass="form-input" placeholder="Ej: Bensound Adventure"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Subir Archivo MP3</label>
                        <asp:FileUpload ID="fupSongFile" runat="server" CssClass="form-file-input" />
                    </div>

                    <div class="form-group">
                        <label class="form-label">O Ruta del Archivo (Virtual/Relativa)</label>
                        <asp:TextBox ID="txtSongPath" runat="server" CssClass="form-input" placeholder="~/SongFiles/bensound-adventure.mp3"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Reproducciones (Plays)</label>
                        <asp:TextBox ID="txtPlays" runat="server" CssClass="form-input" Text="0"></asp:TextBox>
                    </div>
                </div>

                <div style="margin-bottom: 14px;">
                    <asp:Label ID="lblFormMessage" runat="server" ForeColor="#fca5a5" Font-Bold="true"></asp:Label>
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnCancel" runat="server" Text="Cancelar" OnClick="BtnCancel_Click" CssClass="btn-cancel" />
                    <asp:Button ID="btnSave" runat="server" Text="Guardar Canción" OnClick="BtnSave_Click" CssClass="btn-save" />
                </div>
            </asp:Panel>

            <!-- ================= TABLA DE CANCIONES (SPOTIFY STYLE) ================= -->
            <div class="table-container">
                <asp:Repeater ID="rptSongs" runat="server" OnItemCommand="RptSongs_ItemCommand">
                    <HeaderTemplate>
                        <table class="spotify-table">
                            <thead>
                                <tr>
                                    <th style="width: 50px;">#</th>
                                    <th>Canción</th>
                                    <th>Ruta de Audio</th>
                                    <th style="width: 130px; text-align: center;">Reproducciones</th>
                                    <th style="width: 180px;">Preview Rápido</th>
                                    <th style="width: 210px; text-align: right;">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td style="color: var(--text-muted); font-weight: 600;">
                                #<%# Eval("ID_SONG") %>
                            </td>
                            <td>
                                <div class="song-cell">
                                    <div class="song-cover-box">
                                        <svg viewBox="0 0 24 24" fill="currentColor">
                                            <path d="M12 3v10.55c-.59-.34-1.27-.55-2-.55-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4V7h4V3h-6z"/>
                                        </svg>
                                    </div>
                                    <div class="song-details">
                                        <span class="song-title-text"><%# Eval("SONG_NAME") %></span>
                                        <span class="song-path-subtext">ID: <%# Eval("ID_SONG") %></span>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="song-path-subtext" title='<%# Eval("SONG_PATH") %>'>
                                    <%# Eval("SONG_PATH") %>
                                </span>
                            </td>
                            <td style="text-align: center;">
                                <span class="plays-badge">
                                    ▶ <%# Eval("PLAYS") %>
                                </span>
                            </td>
                            <td>
                                <audio controls preload="none" style="height: 30px; width: 170px; filter: invert(0.9) hue-rotate(180deg);">
                                    <source src='<%# FormatAudioUrl(Eval("SONG_PATH")) %>' type="audio/mpeg" />
                                </audio>
                            </td>
                            <td style="text-align: right;">
                                <div class="row-actions" style="justify-content: flex-end;">
                                    <asp:LinkButton ID="btnPlay" runat="server" CommandName="PlaySong" CommandArgument='<%# Eval("ID_SONG") %>' CssClass="action-btn btn-row-play" ToolTip="Reproducir en la barra Spotify">
                                        ▶ Play
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditSong" CommandArgument='<%# Eval("ID_SONG") %>' CssClass="action-btn btn-row-edit" ToolTip="Editar detalles">
                                        ✏ Editar
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteSong" CommandArgument='<%# Eval("ID_SONG") %>' OnClientClick="return confirm('¿Estás seguro de que deseas eliminar esta canción?');" CssClass="action-btn btn-row-delete" ToolTip="Eliminar canción">
                                        🗑 Borrar
                                    </asp:LinkButton>
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Estado vacío -->
                <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-state-box">
                    <svg class="empty-state-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"></circle>
                        <line x1="12" y1="8" x2="12" y2="12"></line>
                        <line x1="12" y1="16" x2="12.01" y2="16"></line>
                    </svg>
                    <h3 style="font-size: 17px; margin-bottom: 6px; color: var(--text-primary);">No se encontraron canciones</h3>
                    <p style="font-size: 13px; color: var(--text-muted);">Intenta con otro término de búsqueda o crea una nueva canción con el botón superior.</p>
                </asp:Panel>
            </div>
        </main>

        <!-- ================= REPRODUCTOR SPOTIFY STICKY BOTTOM ================= -->
        <footer class="spotify-bottom-player">
            <div class="player-left">
                <div class="player-cover">
                    <svg viewBox="0 0 24 24" fill="currentColor">
                        <path d="M12 3v10.55c-.59-.34-1.27-.55-2-.55-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4V7h4V3h-6z"/>
                    </svg>
                </div>
                <div class="player-song-info">
                    <asp:Label ID="lblCurrentPlayingTrack" runat="server" CssClass="player-track-name" Text="Selecciona una canción"></asp:Label>
                    <span class="player-artist-name">PoliMusic Player</span>
                </div>
            </div>

            <div class="player-center">
                <audio id="globalSpotifyAudio" class="player-audio-element" controls autoplay>
                    Tu navegador no soporta el reproductor de audio.
                </audio>
            </div>

            <div class="player-right">
                <span>🔊 Spotify Blue Audio Engine</span>
            </div>
        </footer>

    </form>

    <script type="text/javascript">
        function playTrack(audioUrl, trackName) {
            var audio = document.getElementById('globalSpotifyAudio');
            var trackLabel = document.getElementById('<%= lblCurrentPlayingTrack.ClientID %>');
            if (trackLabel) {
                trackLabel.innerText = trackName;
            }
            if (audio) {
                audio.src = audioUrl;
                audio.play();
            }
        }
    </script>
</body>
</html>
