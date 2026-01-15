using System;
using System.Linq;
using System.Web.UI;

namespace CCP_web
{
    public partial class RequestBlood : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRequests();
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            DataClasses1DataContext db = new DataClasses1DataContext();

            RequestBlood rb = new RequestBlood();
            rb.Patient_Name = txtPatientName.Text; // or replace with patient name input
            rb.Urgency = ddlUrgency.SelectedValue;
            rb.Hospital_Name = txtHospital.Text;
            rb.Blood_Group = txtReqBlood.Text;
            rb.City = txtReqCity.Text;
            rb.Quantity = Convert.ToInt32(txtQuantity.Text);

            db.RequestBloods.InsertOnSubmit(rb);
            db.SubmitChanges();

            LoadRequests();

            txtReqBlood.Text = "";
            txtQuantity.Text = "";
            txtReqCity.Text = "";
            txtHospital.Text = "";
            ddlUrgency.SelectedIndex = 0;
        }

        private void LoadRequests()
        {
            DataClasses1DataContext db = new DataClasses1DataContext();
            gvRequests.DataSource = db.RequestBloods.ToList();
            gvRequests.DataBind();
        }

        protected void gvRequests_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            DataClasses1DataContext db = new DataClasses1DataContext();
            int requestId = Convert.ToInt32(gvRequests.DataKeys[e.RowIndex].Value);
            var request = db.RequestBloods.FirstOrDefault(r => r.Request_ID == requestId);

            if (request != null)
            {
                db.RequestBloods.DeleteOnSubmit(request);
                db.SubmitChanges();
            }

            LoadRequests();
        }
    }
}
