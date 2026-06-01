const WebSocket = require('ws');

const wss = new WebSocket.Server({ port: 8080 });

console.log('WebSocket server started on ws://localhost:8080');

wss.on('connection', function connection(ws) {
  console.log('Client connected');

  ws.on('message', function incoming(message) {
    console.log('received: %s', message);
    ws.send('Hello from server! You sent: ' + message);
  });

  ws.on('close', () => {
    console.log('Client disconnected');
  });
});
