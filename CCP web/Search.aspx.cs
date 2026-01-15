using System;
using System.Linq;
using System.Web.UI;

namespace CCP_web
{
    public partial class Search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

       

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string bloodGroup = txtSearchBlood.Text.Trim();
            string city = txtSearchCity.Text.Trim();

            DataClasses1DataContext db = new DataClasses1DataContext();

            var result = from d in db.Donators
                         where d.BloodGroup == bloodGroup || d.City == city
                         select d;

            // Bind search results to GridView
            gvDonors.DataSource = result.ToList();
            gvDonors.DataBind();                   
        }
    }
}
