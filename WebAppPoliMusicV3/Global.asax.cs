using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace WebAppPoliMusicV3
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Código que se ejecuta al iniciar la aplicación
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }

        void Application_BeginRequest(object sender, EventArgs e)
        {
            string path = Request.AppRelativeCurrentExecutionFilePath;
            if (!string.IsNullOrEmpty(path) &&
                (path.Equals("~/DesktopAdmin.aspx", StringComparison.OrdinalIgnoreCase) ||
                 path.Equals("~/DesktopAdmin", StringComparison.OrdinalIgnoreCase)))
            {
                Response.Redirect("~/Song.aspx", true);
            }
        }
    }
}
