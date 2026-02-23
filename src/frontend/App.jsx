import React, { useState, useEffect } from 'react';
import './App.css';

function App() {
  const [products, setProducts] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    // Fetch products from API
    fetch('/api/products')
      .then(response => response.json())
      .then(data => {
        setProducts(data);
        setLoading(false);
      })
      .catch(error => {
        console.error('Error fetching products:', error);
        setLoading(false);
      });
  }, []);

  return (
    <div className="App">
      <header className="App-header">
        <h1>Zeal Haven - Rapid Flow Startup</h1>
        <p>Building products that move at the speed of innovation</p>
      </header>
      
      <main className="App-main">
        <h2>Our Products</h2>
        
        {loading ? (
          <div className="loading">Loading products...</div>
        ) : (
          <div className="product-grid">
            {products.map(product => (
              <div key={product.id} className="product-card">
                <h3>{product.name}</h3>
                <p className="category">{product.category}</p>
              </div>
            ))}
          </div>
        )}
      </main>
      
      <footer className="App-footer">
        <p>© 2024 Zeal Haven. Built for speed and innovation.</p>
      </footer>
    </div>
  );
}

export default App;