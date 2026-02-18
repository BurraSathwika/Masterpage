using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Configuration;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class contact_us : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void send_Click(object sender, EventArgs e)
        {
            try
            {
                MailMessage mail = new MailMessage("burrasathwika2@gmail.com",mailbox.Text);
                mail.Subject = msg.Text;
                mail.Body = body.Text;

                if (file.HasFile)
                {
                    string filename = file.PostedFile.FileName;
                mail.Attachments.Add(new Attachment(file.PostedFile.InputStream, filename));
                }//postedfile=actual file where the selected and upload
                 //input stream reads the   upload details
                SmtpClient smtp = new SmtpClient("smtp.gmail.com",587);
                smtp.EnableSsl = true;
                smtp.Credentials = new NetworkCredential("burrasathwika2@gmail.com","szix sfkg elve avdf");
                smtp.Send(mail);
                lbl.Text = "Email Sent Successfully";
            }
            catch (Exception ex)
            {
                lbl.Text = ex.Message;
            }
        }
    }
}