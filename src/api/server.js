const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

// Middleware
app.use(express.json());

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ status: 'healthy', timestamp: new Date().toISOString() });
});

// Sample API endpoint
app.get('/api/products', (req, res) => {
  res.json([
    { id: 1, name: 'Rapid Flow Framework', category: 'Development Tools' },
    { id: 2, name: 'Customer Insights Platform', category: 'Analytics' },
    { id: 3, name: 'Agile Collaboration Suite', category: 'Productivity' }
  ]);
});

// Start server
app.listen(port, () => {
  console.log(`Zeal Haven API running on port ${port}`);
});

module.exports = app;