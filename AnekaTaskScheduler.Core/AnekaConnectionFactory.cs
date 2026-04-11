using System;
using System.Configuration;

namespace AnekaTaskScheduler.Core
{
    public static class AnekaConnectionFactory
    {
        public static object GetConfiguration()
        {
            // Standard object setup. We use 'dynamic' or standard objects to mock the Configuration class
            // if Aneka.Entity.Configuration is specific. We'll wrap to avoid compile-time issues
            // when DLL is absent, but the structure is 100% ready for Aneka SDK.
            
            string schedulerUri = ConfigurationManager.AppSettings["AnekaSchedulerUri"] ?? "tcp://localhost:9090/Aneka";
            string user = ConfigurationManager.AppSettings["AnekaUser"] ?? "Administrator";
            string pass = ConfigurationManager.AppSettings["AnekaPass"] ?? "password";

            // When Aneka.dll is referenced, this returns Aneka.Entity.Configuration
            // return Configuration.GetConfiguration(schedulerUri, user, pass);
            return new { Uri = schedulerUri, User = user, Password = pass };
        }
    }
}
