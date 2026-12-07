<style>
  .ficha-producto {
    max-width: 960px;
    margin: 32px auto 48px;
    padding: 0 20px;
  }

  .ficha-producto-panel {
    display: grid;
    grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
    align-items: center;
    border: 1px solid #e5e7eb;
    border-radius: 16px;
    overflow: hidden;
    background: #fff;
  }

  .ficha-producto-foto {
    padding: 24px;
  }

  .ficha-producto-foto img {
    display: block;
    width: 100%;
    height: 300px;
    object-fit: contain;
  }

  .ficha-producto-info {
    padding: 28px;
  }

  .ficha-producto-info h2 {
    margin: 8px 0 16px;
    font-size: clamp(1.5rem, 3vw, 2.1rem);
  }

  .ficha-producto-info .price-final {
    font-size: 1.5rem;
  }

  .ficha-producto-info .product-add {
    margin-top: 20px;
    max-width: 280px;
  }

  @media (max-width: 640px) {
    .ficha-producto-panel {
      grid-template-columns: 1fr;
    }

    .ficha-producto-foto img {
      height: 220px;
    }

    .ficha-producto-info {
      padding: 20px;
    }
  }
</style>


<section class="ficha-producto">
  <p><a href="index.php?page=Tienda">← Volver a Tienda</a></p>

  {{if hayProducto}}
    <article class="ficha-producto-panel">
      <div class="ficha-producto-foto">
        <img src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{productName}}"
             onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
      </div>

      <div class="ficha-producto-info">
        <span class="product-card-cat">{{categoriaNombre}}</span>
        <h2>{{productName}}</h2>

        <div class="product-card-price">
          <span class="price-final">L {{precioFinal}}</span>
          {{if enOferta}}
            <span class="price-old">L {{precioNormal}}</span>
          {{endif enOferta}}
        </div>

        {{if hayStock}}
          <form action="index.php?page=Carrito" method="post" class="product-add">
            <input type="hidden" name="accion" value="agregar" />
            <input type="hidden" name="productId" value="{{productId}}" />
            <input type="hidden" name="volver" value="index.php?page=Tienda" />
            <button type="submit">+ Agregar al carrito</button>
          </form>
        {{endif hayStock}}

        {{ifnot hayStock}}
          <p class="product-out">Agotado</p>
        {{endifnot hayStock}}
      </div>
    </article>
  {{endif hayProducto}}

  {{ifnot hayProducto}}
    <h2>Producto no encontrado</h2>
    <p>Volvé a Tienda y seleccioná un producto del catálogo.</p>
  {{endifnot hayProducto}}
</section>