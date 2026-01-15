using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CCP_web
{
    public partial class Donation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDonors();
            }
        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            DataClasses1DataContext db = new DataClasses1DataContext();

            bool availability = ddlAvailability.SelectedValue == "1";

            Donator d = new Donator();
            d.Name = txtName.Text;
            d.BloodGroup = txtBlood.Text;
            d.City = txtCity.Text;
            d.Contact = txtContact.Text;
            d.Availability = availability;

            db.Donators.InsertOnSubmit(d);
            db.SubmitChanges();

            // 🔄 Reload donors on frontend
            LoadDonors();

            // (Optional) Clear fields
            txtName.Text = "";
            txtBlood.Text = "";
            txtCity.Text = "";
            txtContact.Text = "";
            ddlAvailability.SelectedIndex = 0;
        }

        private void LoadDonors()
        {
            DataClasses1DataContext db = new DataClasses1DataContext();

            gvDonors.DataSource = db.Donators.ToList();
            gvDonors.DataBind();
        }
        protected void gvDonors_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            DataClasses1DataContext db = new DataClasses1DataContext();

            int donorId = Convert.ToInt32(gvDonors.DataKeys[e.RowIndex].Value);
            var donor = db.Donators.FirstOrDefault(d => d.DonorID == donorId); // Correct PK

            if (donor != null)
            {
                db.Donators.DeleteOnSubmit(donor);
                db.SubmitChanges();
            }

            LoadDonors(); // Refresh GridView
        }

    }
}