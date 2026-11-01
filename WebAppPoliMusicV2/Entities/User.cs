using System;
using System.Collections.Generic;
using System.Web;
//namespace debe conservarse uwu
namespace WebAppPoliMusicV2.Entities
{
    public class User
    {
        public User()
        {
        }
        //Clase de tipo mojo en c#(diferencia entre clase poco y pojo se diferencian en la implementación de métodos)
        //Estas clases se colocan en el entiti por que interesa que solo tengan los getters and setters.
        public User(int id, string username, string password, string email, string birthday, int userType, string photo)
        {
            ID = id;
            UserName = username;
            Password = password;
            Email = email;
            Birthday = birthday;
            UserType = userType;
            Photo = photo;
        }
        //Se llaman propiedades en c#
        public int ID { get; set; }
        public string UserName { get; set; }
        public string Password { get; set; }
        public string Email { get; set; }
        public string Birthday { get; set; }
        public int UserType { get; set; }
        public string Photo { get; set; }
    }

}