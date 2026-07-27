using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(Online_Medical_Store.Startup))]
namespace Online_Medical_Store
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
