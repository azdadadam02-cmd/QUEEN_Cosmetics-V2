import { Route, Routes } from 'react-router-dom';
import Layout from './components/Layout.jsx';
import Cart from './pages/Cart.jsx';
import Home from './pages/Home.jsx';
import Packs from './pages/Packs.jsx';
import Product from './pages/Product.jsx';
import Products from './pages/Products.jsx';

export default function App() {
  return (
    <Routes>
      <Route element={<Layout />}>
        <Route index element={<Home />} />
        <Route path="produits" element={<Products />} />
        <Route path="produits/:id" element={<Product />} />
        <Route path="packs" element={<Packs />} />
        <Route path="panier" element={<Cart />} />
        <Route path="*" element={<p className="empty">Page introuvable.</p>} />
      </Route>
    </Routes>
  );
}
