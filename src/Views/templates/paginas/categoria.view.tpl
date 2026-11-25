<section class="page-placeholder">
  {{if categoriaValida}}
    <h2><i class="fas fa-list"></i> Categoría: {{categoriaNombre}}</h2>
    <p>Próximamente aquí se mostrarán en tarjetas los productos de la categoría {{categoriaNombre}}.</p>
  {{endif categoriaValida}}
  {{ifnot categoriaValida}}
    <h2>Categoría no encontrada</h2>
    <p>La categoría solicitada no existe. Elija una opción del menú Categorías.</p>
  {{endifnot categoriaValida}}
</section>