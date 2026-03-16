const express = require('express')
const app = express()

const eventController = require('./app/controllers/EventController')

app.use(express.json())

app.use('/api', eventController)

const PORT = 3000

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`)
})