<article class="product-card">
  {{if enOferta}}
    <span class="product-badge">Oferta</span>
  {{endif enOferta}}
  <div class="product-card-img">
  <a href="index.php?page=DetalleProducto&amp;productId={{productId}}">
    <img src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{productName}}" loading="lazy"
         onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
  </a>
</div>
  <div class="product-card-body">
    <span class="product-card-cat">{{categoriaNombre}}</span>
    <h3 class="product-card-name">
  <a href="index.php?page=DetalleProducto&amp;productId={{productId}}">
    {{productName}}
  </a>
</h3>
    <div class="product-card-price">
      <span class="price-final">L {{precioFinal}}</span>
      {{if enOferta}}
        <span class="price-old">L {{precioNormal}}</span>
        <span class="price-discount">({{descuento}}% DESC)</span>
      {{endif enOferta}}
    </div>
    {{ifnot hayStock}}
      <span class="product-out">Agotado</span>
    {{endifnot hayStock}}
    {{if hayStock}}
      <form action="index.php?page=Carrito" method="post" class="product-add">
        <input type="hidden" name="accion" value="agregar" />
        <input type="hidden" name="productId" value="{{productId}}" />
        <input type="hidden" name="volver" value="{{~volver}}" />
        <button type="submit"><i class="fas fa-cart-plus"></i> Agregar</button>
      </form>
    {{endif hayStock}}
  </div>
</article>