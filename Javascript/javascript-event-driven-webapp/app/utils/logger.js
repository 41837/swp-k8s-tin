function logEvent(event) {
    console.log("Event Log:", JSON.stringify(event, null, 2))
}

module.exports = { logEvent }