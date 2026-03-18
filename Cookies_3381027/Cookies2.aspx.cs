using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cookies_3381027
{
    public partial class Cookies2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Verificamos si las cookies llegaron
            if (Request.Cookies["ddlCategory"] != null)
            {
                try
                {
                    // Intentamos leer TODO
                    lblCategory.Text = Request.Cookies["ddlCategory"].Value;
                    lblSupplier.Text = Request.Cookies["ddlSupplier"].Value;
                    lblProduct.Text = Request.Cookies["strProduct"].Value;
                    txtDescription.Text = Request.Cookies["strDescription"].Value;
                    lblImage.Text = Request.Cookies["strImage"].Value;

                    Decimal decPrice = Convert.ToDecimal(Request.Cookies["decPrice"].Value);
                    lblPrice.Text = decPrice.ToString("c");

                    lblNumberInStock.Text = Request.Cookies["bytNumberInStock"].Value;
                    lblNumberOnOrder.Text = Request.Cookies["bytNumberOnOrder"].Value;
                    lblReorderLevel.Text = Request.Cookies["bytReorderLevel"].Value;

                    Byte bytNumberInStock = Convert.ToByte(Request.Cookies["bytNumberInStock"].Value);
                    Byte bytNumberOnOrder = Convert.ToByte(Request.Cookies["bytNumberOnOrder"].Value);

                    Decimal decValueInStock = decPrice * bytNumberInStock;
                    Decimal decValueOnOrder = decPrice * bytNumberOnOrder;

                    lblValueInStock.Text = decValueInStock.ToString("c");
                    lblValueOnOrder.Text = decValueOnOrder.ToString("c");
                }
                catch (Exception ex)
                {
                    // 2. Si alguna cookie o control falta, el programa no explota. Nos muestra este mensaje:
                    Response.Write("<h3>Ocurrió un error leyendo los datos: " + ex.Message + "</h3>");
                    Response.Write("<p>Revisa que todas las cookies se estén guardando bien en la página 1.</p>");
                }
            }
            else
            {
                // 3. Si entraste directo a la página 2 sin pasar por el formulario
                Response.Write("<h3>No hay datos en memoria. Por favor llena el formulario primero.</h3>");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cookies1.aspx");
        }
    }
}