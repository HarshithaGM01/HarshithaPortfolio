using Microsoft.AspNetCore.Mvc;
using HarshithaPortfolio.Models;

namespace HarshithaPortfolio.Controllers
{
    public class HomeController : Controller
    {
        private readonly ILogger<HomeController> _logger;
        private readonly IConfiguration _config;

        public HomeController(ILogger<HomeController> logger, IConfiguration config)
        {
            _logger = logger;
            _config = config;
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult SendMessage([FromForm] ContactMessage model)
        {
            if (!ModelState.IsValid)
                return BadRequest("Invalid form data.");

            // Log the message (replace with email/DB logic as needed)
            _logger.LogInformation(
                "Contact form submission from {Name} <{Email}>: {Message}",
                model.Name, model.Email, model.Message
            );

            // ── Optional: Send email via Azure Communication Services ──────────
            // Uncomment and configure appsettings.json with your ACS connection string
            //
            // var connectionString = _config["AzureCommunicationServices:ConnectionString"];
            // var emailClient = new EmailClient(connectionString);
            // await emailClient.SendAsync(
            //     WaitUntil.Completed,
            //     senderAddress: "DoNotReply@your-domain.azurecomm.net",
            //     recipientAddress: "gmharshitha@gmail.com",
            //     subject: $"Portfolio contact from {model.Name}",
            //     plainTextContent: $"From: {model.Name} <{model.Email}>\n\n{model.Message}"
            // );

            return Ok();
        }
    }
}
