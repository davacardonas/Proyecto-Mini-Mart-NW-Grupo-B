<section class="historial">
  <div class="catalogo-header">
    <h2><i class="fas fa-receipt"></i> Mis compras</h2>
    <span class="catalogo-count">{{totalCompras}} compra(s)</span>
  </div>
  {{if hayCompras}}
    <div class="tabla-scroll">
      <table class="tabla-historial">
        <thead>
          <tr>
            <th>Pedido</th>
            <th>Fecha</th>
            <th class="num">Artículos</th>
            <th class="num">Total</th>
            <th class="num">Cobrado en PayPal</th>
            <th>Estado</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
          {{foreach compras}}
            <tr>
              <td>#{{orderId}}</td>
              <td>{{fecha}}</td>
              <td class="num">{{articulos}}</td>
              <td class="num">L {{total}}</td>
              <td class="num">{{if hayTransaccion}}{{montoPagado}} {{monedaPagada}}{{endif hayTransaccion}}</td>
              <td><span class="estado estado-{{estadoClase}}">{{estadoTexto}}</span></td>
              <td><a class="btn-detalle" href="index.php?page=Transacciones_Detalle&orderId={{orderId}}">Ver detalle</a></td>
            </tr>
          {{endfor compras}}
        </tbody>
      </table>
    </div>
  {{endif hayCompras}}
  {{ifnot hayCompras}}
    <div class="historial-vacio">
      <i class="fas fa-shopping-bag"></i>
      <p>Todavía no ha realizado compras.</p>
      <a class="btn-detalle" href="index.php?page=Tienda">Ir a la tienda</a>
    </div>
  {{endifnot hayCompras}}
</section>