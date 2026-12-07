<section class="catalogo" data-pagina-productos>
  <div class="catalogo-header">
    <h2>Todos los productos</h2>
    <span class="catalogo-count">Mostrando {{cantidadMostrada}} de {{totalProductos}} productos</span>
  </div>
  {{if hayFlash}}
    <p class="flash-carrito">{{flash}} <a href="index.php?page=Carrito">Ver carrito</a></p>
  {{endif hayFlash}}
  {{if hayProductos}}
    <div class="product-grid">
      {{foreach productos}}
        {{include partials/productcard}}
      {{endfor productos}}
    </div>
  {{endif hayProductos}}
  {{ifnot hayProductos}}
    <p class="catalogo-vacio">Todavía no hay productos disponibles.</p>
  {{endifnot hayProductos}}
</section>