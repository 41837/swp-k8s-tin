from app.utils.logger import get_logger

logger = get_logger()

def handle_event(event_name, data):

    logger.info(f"Processing event: {event_name}")

    return {
        "event": event_name,
        "data": data
    }