from pydantic import BaseModel

class Event(BaseModel):
    event_name: str
    data: dict