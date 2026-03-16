using Microsoft.AspNetCore.Mvc;

namespace EventDrivenWebApp.Controllers
{
    [ApiController]
    [Route("api/event")]
    public class EventController : ControllerBase
    {
        private readonly ILogger<EventController> _logger;

        public EventController(ILogger<EventController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult GetEvent()
        {
            _logger.LogInformation("Event API called");

            var result = new
            {
                status = "success",
                message = "Event Driven Web API running",
                time = DateTime.Now
            };

            return Ok(result);
        }
    }
}