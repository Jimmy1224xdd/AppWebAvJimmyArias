using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV3
{
    public partial class Song : System.Web.UI.Page
    {
        private string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verificación de autenticación y sesión
            if (!User.Identity.IsAuthenticated && Session[EntityLayer.PoliMusicV3.Util.Constants.USER] == null)
            {
                Response.Redirect("Login.aspx", true);
                return;
            }

            if (!Page.IsPostBack)
            {
                SetupUserProfile();
                LoadSongs(string.Empty);
            }
        }

        private void SetupUserProfile()
        {
            EntityLayer.PoliMusicV3.User user = Session[EntityLayer.PoliMusicV3.Util.Constants.USER] as EntityLayer.PoliMusicV3.User;
            if (user != null)
            {
                lblUserName.Text = user.UserName;
                lblUserSession.Text = user.UserName;
                lblUserRole.Text = (user.UserType == EntityLayer.PoliMusicV3.Util.Constants.ID_USER_ADMIN) ? "Administrador" : "Usuario";

                if (!string.IsNullOrEmpty(user.Photo))
                {
                    imgUserAvatar.ImageUrl = FormatImageUrl(user.Photo);
                }
                else
                {
                    imgUserAvatar.ImageUrl = ResolveUrl("~/UserImages/default.jpg");
                }
            }
            else
            {
                lblUserName.Text = User.Identity.Name;
                lblUserSession.Text = User.Identity.Name;
                lblUserRole.Text = "Usuario";
                imgUserAvatar.ImageUrl = ResolveUrl("~/UserImages/default.jpg");
            }
        }

        public string FormatImageUrl(string photoPath)
        {
            if (string.IsNullOrEmpty(photoPath))
            {
                return ResolveUrl("~/UserImages/default.jpg");
            }
            if (photoPath.StartsWith("~"))
            {
                return ResolveUrl(photoPath);
            }
            if (!photoPath.StartsWith("/") && !photoPath.StartsWith("http"))
            {
                return ResolveUrl("~/" + photoPath.TrimStart('/'));
            }
            return photoPath;
        }

        public string FormatAudioUrl(object pathObj)
        {
            if (pathObj == null) return string.Empty;
            string path = pathObj.ToString();
            if (string.IsNullOrEmpty(path)) return string.Empty;

            if (path.StartsWith("~"))
            {
                return ResolveUrl(path);
            }
            if (path.StartsWith("../"))
            {
                return ResolveUrl("~/" + path.Substring(3));
            }
            if (!path.StartsWith("/") && !path.StartsWith("http"))
            {
                return ResolveUrl("~/" + path.TrimStart('/'));
            }
            return path;
        }

        private void LoadSongs(string query)
        {
            BLL.PoliMusicV3.Song bll = new BLL.PoliMusicV3.Song(strConnString);
            DataTable dtSongs;

            if (string.IsNullOrEmpty(query))
            {
                dtSongs = bll.Read();
            }
            else
            {
                dtSongs = bll.Search(query);
            }

            int totalSongs = dtSongs.Rows.Count;
            int totalPlays = 0;

            foreach (DataRow row in dtSongs.Rows)
            {
                if (row["PLAYS"] != DBNull.Value)
                {
                    totalPlays += Convert.ToInt32(row["PLAYS"]);
                }
            }

            lblTotalSongs.Text = totalSongs.ToString();
            lblTotalPlays.Text = totalPlays.ToString("N0");

            if (totalSongs == 0)
            {
                pnlEmpty.Visible = true;
                rptSongs.Visible = false;
            }
            else
            {
                pnlEmpty.Visible = false;
                rptSongs.Visible = true;
                rptSongs.DataSource = dtSongs;
                rptSongs.DataBind();
            }
        }

        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            LoadSongs(txtSearch.Text.Trim());
        }

        protected void BtnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            LoadSongs(string.Empty);
        }

        protected void BtnToggleForm_Click(object sender, EventArgs e)
        {
            if (pnlSongForm.Visible)
            {
                pnlSongForm.Visible = false;
                btnToggleForm.Text = "+ Nueva Canción";
                ClearForm();
            }
            else
            {
                ClearForm();
                lblFormTitle.Text = "Nueva Canción";
                pnlSongForm.Visible = true;
                btnToggleForm.Text = "✕ Cerrar Formulario";
            }
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            lblFormMessage.Text = string.Empty;
            int songId = 0;
            int.TryParse(hfSongId.Value, out songId);

            string songName = txtSongName.Text.Trim();
            string songPath = txtSongPath.Text.Trim();
            int plays = 0;
            int.TryParse(txtPlays.Text.Trim(), out plays);

            // Manejo de carga de archivo MP3 si se adjunta
            if (fupSongFile.HasFile)
            {
                string uploadFolder = "~/SongFiles/";
                string saveStatus = new FileManagement().SaveSongOnServer(fupSongFile, uploadFolder, string.Empty);

                if (!string.IsNullOrEmpty(saveStatus))
                {
                    lblFormMessage.Text = saveStatus;
                    return;
                }

                songPath = uploadFolder + fupSongFile.FileName;
            }

            EntityLayer.PoliMusicV3.Song song = new EntityLayer.PoliMusicV3.Song(songId, songName, songPath, plays);
            BLL.PoliMusicV3.Song bll = new BLL.PoliMusicV3.Song(strConnString);

            string validationError = bll.Validations(song, songId == 0);
            if (!string.IsNullOrEmpty(validationError))
            {
                lblFormMessage.Text = validationError;
                return;
            }

            if (songId == 0)
            {
                int newId = bll.Save(song);
                if (newId > 0)
                {
                    ShowGlobalMessage("Canción \"" + songName + "\" registrada exitosamente.", true);
                }
                else
                {
                    ShowGlobalMessage("No se pudo registrar la canción.", false);
                }
            }
            else
            {
                int updated = bll.Update(song);
                if (updated > 0)
                {
                    ShowGlobalMessage("Canción #" + songId + " actualizada exitosamente.", true);
                }
                else
                {
                    ShowGlobalMessage("No se pudo actualizar la canción.", false);
                }
            }

            pnlSongForm.Visible = false;
            btnToggleForm.Text = "+ Nueva Canción";
            ClearForm();
            LoadSongs(txtSearch.Text.Trim());
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlSongForm.Visible = false;
            btnToggleForm.Text = "+ Nueva Canción";
        }

        protected void RptSongs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int idSong = Convert.ToInt32(e.CommandArgument);
            BLL.PoliMusicV3.Song bll = new BLL.PoliMusicV3.Song(strConnString);

            if (e.CommandName == "PlaySong")
            {
                // Incrementar contador de reproducciones en base de datos
                bll.IncrementPlays(idSong);

                DataTable dt = bll.ReadById(idSong);
                if (dt.Rows.Count > 0)
                {
                    string name = dt.Rows[0]["SONG_NAME"].ToString();
                    string path = FormatAudioUrl(dt.Rows[0]["SONG_PATH"]);
                    lblCurrentPlayingTrack.Text = name;

                    // Script para actualizar y reproducir inmediatamente en el reproductor Spotify inferior
                    string jsScript = string.Format("playTrack('{0}', '{1}');", path.Replace("'", "\\'"), name.Replace("'", "\\'"));
                    ClientScript.RegisterStartupScript(this.GetType(), "PlayNow", jsScript, true);
                }

                LoadSongs(txtSearch.Text.Trim());
            }
            else if (e.CommandName == "EditSong")
            {
                DataTable dt = bll.ReadById(idSong);
                if (dt.Rows.Count > 0)
                {
                    hfSongId.Value = idSong.ToString();
                    txtSongName.Text = dt.Rows[0]["SONG_NAME"].ToString();
                    txtSongPath.Text = dt.Rows[0]["SONG_PATH"].ToString();
                    txtPlays.Text = dt.Rows[0]["PLAYS"].ToString();

                    lblFormTitle.Text = "Editar Canción #" + idSong;
                    pnlSongForm.Visible = true;
                    btnToggleForm.Text = "✕ Cerrar Formulario";
                    lblFormMessage.Text = string.Empty;
                }
            }
            else if (e.CommandName == "DeleteSong")
            {
                int rows = bll.Delete(idSong);
                if (rows > 0)
                {
                    ShowGlobalMessage("Canción #" + idSong + " eliminada del catálogo.", true);
                }
                else
                {
                    ShowGlobalMessage("Error al eliminar la canción #" + idSong, false);
                }
                LoadSongs(txtSearch.Text.Trim());
            }
        }

        private void ClearForm()
        {
            hfSongId.Value = "0";
            txtSongName.Text = string.Empty;
            txtSongPath.Text = string.Empty;
            txtPlays.Text = "0";
            lblFormMessage.Text = string.Empty;
        }

        private void ShowGlobalMessage(string message, bool isSuccess)
        {
            lblGlobalMessage.Text = message;
            lblGlobalMessage.CssClass = isSuccess ? "alert-box alert-success" : "alert-box alert-danger";
            lblGlobalMessage.Visible = true;
        }
    }
}
