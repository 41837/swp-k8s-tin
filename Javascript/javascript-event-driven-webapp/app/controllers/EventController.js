const express = require('express')
const router = express.Router()

const { handleEvent } = require('../events/eventHandler')

router.get('/event', (req, res) => {

    const event = handleEvent("user_request")

    res.json({
        message: "Event received",
        data: event
    })

})

module.exports = router