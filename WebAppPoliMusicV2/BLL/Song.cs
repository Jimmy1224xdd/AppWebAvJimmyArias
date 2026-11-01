using System;
using System.Collections.Generic;
using System.Data;
using System.Web;

namespace WebAppPoliMusicV2.BLL
{
    public class Song
    {
        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        public int Save(Entities.Song song)
        {
            return new DAL.Song(strConnectionString).Save(song);
        }

        public DataTable Read()
        {
            return new DAL.Song(strConnectionString).Read();
        }

        public DataTable ReadById(int idSong)
        {
            return new DAL.Song(strConnectionString).ReadById(idSong);
        }

        public DataTable Search(string query)
        {
            return new DAL.Song(strConnectionString).Search(query);
        }

        public int Update(Entities.Song song)
        {
            return new DAL.Song(strConnectionString).Update(song);
        }

        public int Delete(int idSong)
        {
            return new DAL.Song(strConnectionString).Delete(idSong);
        }

        public int IncrementPlays(int idSong)
        {
            return new DAL.Song(strConnectionString).IncrementPlays(idSong);
        }

        public int CheckExistSong(string songName)
        {
            return new DAL.Song(strConnectionString).CheckExistSong(songName);
        }

        public string Validations(Entities.Song song, bool isNew)
        {
            if (string.IsNullOrEmpty(song.SongName) || song.SongName.Trim() == string.Empty)
            {
                return "El nombre de la canción es obligatorio.";
            }

            if (string.IsNullOrEmpty(song.SongPath) || song.SongPath.Trim() == string.Empty)
            {
                return "La ruta o archivo de la canción es obligatorio.";
            }

            if (isNew)
            {
                int exists = CheckExistSong(song.SongName.Trim());
                if (exists > 0)
                {
                    return "Ya existe una canción registrada con ese nombre.";
                }
            }

            return string.Empty;
        }
    }
}
