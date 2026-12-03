<section class="carrito">
  <div class="catalogo-header">
    <h2><i class="fas fa-credit-card"></i> Confirmar pedido #{{orderId}}</h2>
  </div>
  {{if hayError}}
    <p class="carrito-msg">{{error}}</p>
  {{endif hayError}}
  <div class="carrito-layout">
    <div class="carrito-lista">
      {{foreach items}}
        <article class="carrito-item">
          <img class="carrito-img" src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{productName}}" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
          <div class="carrito-info">
            <h3>{{productName}}</h3>
            <span class="carrito-precio">{{cantidad}} x L {{precio}}</span>
          </div>
          <div class="carrito-lado">
            <strong class="carrito-importe">L {{importe}}</strong>
          </div>
        </article>
      {{endfor items}}
    </div>
    <aside class="carrito-resumen">
      <h3>Resumen</h3>
      <div class="carrito-fila"><span>Subtotal</span><span>L {{subtotal}}</span></div>
      <div class="carrito-fila"><span>ISV (15%)</span><span>L {{isv}}</span></div>
      <div class="carrito-fila carrito-total"><span>Total</span><span>L {{total}}</span></div>
      <form action="index.php?page=Checkout_Checkout" method="post">
        <button type="submit" class="carrito-pagar">Pagar con PayPal</button>
      </form>
      <a class="carrito-seguir" href="index.php?page=Carrito">Volver al carrito</a>
    </aside>
  </div>
</section>
