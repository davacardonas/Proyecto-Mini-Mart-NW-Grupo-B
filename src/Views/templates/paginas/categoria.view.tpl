<section class="catalogo" data-pagina-productos>
  {{if categoriaValida}}
    <div class="catalogo-header">
      <h2>{{categoriaNombre}}</h2>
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
      <p class="catalogo-vacio">Todavía no hay productos en esta categoría.</p>
    {{endifnot hayProductos}}
  {{endif categoriaValida}}
  {{ifnot categoriaValida}}
    <div class="page-placeholder">
      <h2>Categoría no encontrada</h2>
      <p>La categoría solicitada no existe. Elija una opción del menú Categorías.</p>
    </div>
  {{endifnot categoriaValida}}
</section>