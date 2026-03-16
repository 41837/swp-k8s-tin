from fastapi import FastAPI
from app.events.event_handler import handle_event
from app.models.event_model import Event
from app.utils.logger import get_logger

app = FastAPI()
logger = get_logger()

@app.post("/event")
def receive_event(event: Event):

    logger.info("Event received")

    result = handle_event(event.event_name, event.data)

    return {
        "status": "success",
        "result": result
    }