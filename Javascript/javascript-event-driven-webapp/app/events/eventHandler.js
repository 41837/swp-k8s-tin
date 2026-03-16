const { logEvent } = require('../utils/logger')

function handleEvent(type) {

    const event = {
        event_type: type,
        status: "processed",
        timestamp: new Date()
    }

    logEvent(event)

    return event
}

module.exports = { handleEvent }