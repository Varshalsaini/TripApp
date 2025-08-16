const http = require('http');

// Test if the backend server is running
const testBackend = () => {
  const options = {
    hostname: 'localhost',
    port: 5000,
    path: '/api/health',
    method: 'GET',
  };

  const req = http.request(options, (res) => {
    console.log(`Backend Status: ${res.statusCode}`);
    let data = '';
    
    res.on('data', (chunk) => {
      data += chunk;
    });
    
    res.on('end', () => {
      console.log('Backend Response:', data);
    });
  });

  req.on('error', (e) => {
    console.error('Backend is not running:', e.message);
    console.log('Please start the backend server with: npm start');
  });

  req.end();
};

testBackend();
