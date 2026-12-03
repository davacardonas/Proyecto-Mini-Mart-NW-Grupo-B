<section class="carrito">
  <div class="catalogo-header">
    <h2><i class="fas fa-shopping-cart"></i> Carrito de Compras</h2>
    <span class="catalogo-count">{{articulos}} artículo(s)</span>
  </div>
  {{if hayMensaje}}
    <p class="carrito-msg">{{mensaje}}</p>
  {{endif hayMensaje}}
  {{if hayItems}}
    <div class="carrito-layout">
      <div class="carrito-lista">
        {{foreach items}}
          <article class="carrito-item">
            <img class="carrito-img" src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{productName}}" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
            <div class="carrito-info">
              <h3>{{productName}}</h3>
              <span class="carrito-precio">L {{precio}} c/u</span>
              <form action="index.php?page=Carrito" method="post" class="carrito-cantidad">
                <input type="hidden" name="accion" value="actualizar" />
                <input type="hidden" name="productId" value="{{productId}}" />
                <label>Cantidad
                  <input type="number" name="cantidad" value="{{cantidad}}" min="1" max="{{stock}}" />
                </label>
                <button type="submit">Actualizar</button>
              </form>
            </div>
            <div class="carrito-lado">
              <strong class="carrito-importe">L {{importe}}</strong>
              <form action="index.php?page=Carrito" method="post">
                <input type="hidden" name="accion" value="eliminar" />
                <input type="hidden" name="productId" value="{{productId}}" />
                <button type="submit" class="carrito-quitar"><i class="fas fa-trash"></i> Quitar</button>
              </form>
            </div>
          </article>
        {{endfor items}}
      </div>
      <aside class="carrito-resumen">
        <h3>Resumen</h3>
        <div class="carrito-fila"><span>Subtotal</span><span>L {{subtotal}}</span></div>
        <div class="carrito-fila"><span>ISV (15%)</span><span>L {{isv}}</span></div>
        <div class="carrito-fila carrito-total"><span>Total</span><span>L {{total}}</span></div>
        <form action="index.php?page=Carrito" method="post">
          <input type="hidden" name="accion" value="pagar" />
          <button type="submit" class="carrito-pagar">Pagar</button>
        </form>
        <a class="carrito-seguir" href="index.php?page=Tienda">Seguir comprando</a>
      </aside>
    </div>
  {{endif hayItems}}
  {{ifnot hayItems}}
    <p class="catalogo-vacio">Tu carrito está vacío. <a href="index.php?page=Tienda">Ir a la tienda</a></p>
  {{endifnot hayItems}}
</section>
