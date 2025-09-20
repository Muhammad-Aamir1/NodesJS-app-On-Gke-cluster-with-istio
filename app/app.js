const express = require("express");
const app = express();
const PORT = process.env.PORT || 8080;
const VERSION = process.env.VERSION || "v1";

app.get("/echo", (req, res) => {
  res.send(`Hello from Echo App ${VERSION}`);
});

app.listen(PORT, () => {
  console.log(`App ${VERSION} running on port ${PORT}`);
});
