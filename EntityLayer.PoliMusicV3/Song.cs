using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace EntityLayer.PoliMusicV3
{
    public class Song
    {
        public Song()
        {
        }

        public Song(int id, string songName, string songPath, int plays)
        {
            ID = id;
            SongName = songName;
            SongPath = songPath;
            Plays = plays;
        }

        public int ID { get; set; }
        public int ID_SONG { get { return ID; } set { ID = value; } }

        public string SongName { get; set; }
        public string SONG_NAME { get { return SongName; } set { SongName = value; } }

        public string SongPath { get; set; }
        public string SONG_PATH { get { return SongPath; } set { SongPath = value; } }

        public int Plays { get; set; }
        public int PLAYS { get { return Plays; } set { Plays = value; } }
    }
}
