<section class="carrito">
  {{if hayPago}}
    <div class="catalogo-header">
      <h2><i class="fas fa-check-circle"></i> Pedido #{{orderId}} pagado</h2>
    </div>
    <p class="flash-carrito">{{mensaje}}</p>
    <p>Total pagado: <strong>L {{total}}</strong></p>
    <a class="carrito-seguir" href="index.php?page=Tienda">Seguir comprando</a>
  {{endif hayPago}}
  {{if sinPago}}
    <div class="catalogo-header">
      <h2><i class="fas fa-exclamation-circle"></i> No se pudo confirmar el pago</h2>
    </div>
    <p class="carrito-msg">{{mensaje}}</p>
    <a class="carrito-seguir" href="index.php?page=Carrito">Volver al carrito</a>
  {{endif sinPago}}
</section>
