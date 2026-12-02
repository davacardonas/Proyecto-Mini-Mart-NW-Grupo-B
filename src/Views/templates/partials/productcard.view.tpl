<article class="product-card">
  {{if enOferta}}
    <span class="product-badge">Oferta</span>
  {{endif enOferta}}
  <div class="product-card-img">
        <img src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{productName}}" loading="lazy" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
  </div>
  <div class="product-card-body">
    <span class="product-card-cat">{{categoriaNombre}}</span>
    <h3 class="product-card-name">{{productName}}</h3>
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
  </div>
</article>