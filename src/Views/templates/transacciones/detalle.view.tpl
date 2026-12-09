<section class="historial">
  {{if hayOrden}}
    <div class="catalogo-header">
      <h2><i class="fas fa-file-invoice"></i> Pedido #{{orderId}}</h2>
      <span class="estado estado-{{estadoClase}}">{{estadoTexto}}</span>
    </div>
    <div class="detalle-layout">
      <div class="detalle-productos">
        <table class="tabla-historial">
          <thead>
            <tr>
              <th>Producto</th>
              <th class="num">Cantidad</th>
              <th class="num">Precio</th>
              <th class="num">Importe</th>
            </tr>
          </thead>
          <tbody>
            {{foreach productos}}
              <tr>
                <td class="detalle-producto"><img src="{{~BASE_DIR}}/{{productImgUrl}}" alt="{{nombre}}" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" /> {{nombre}}</td>
                <td class="num">{{cantidad}}</td>
                <td class="num">L {{precio}}</td>
                <td class="num">L {{importe}}</td>
              </tr>
            {{endfor productos}}
          </tbody>
        </table>
      </div>
      <aside class="detalle-resumen">
        <h3>Resumen</h3>
        <div class="detalle-fila"><span>Fecha</span><span>{{fecha}}</span></div>
        {{if esAdmin}}
          <div class="detalle-fila"><span>Cliente</span><span>{{username}}</span></div>
          <div class="detalle-fila"><span>Correo</span><span>{{useremail}}</span></div>
        {{endif esAdmin}}
        <div class="detalle-fila"><span>Subtotal</span><span>L {{subtotal}}</span></div>
        <div class="detalle-fila"><span>ISV (15%)</span><span>L {{impuesto}}</span></div>
        <div class="detalle-fila detalle-total"><span>Total</span><span>L {{total}}</span></div>
        <h3>Pago con PayPal</h3>
        {{if hayTransaccion}}
          <div class="detalle-fila"><span>Monto cobrado</span><span>{{montoPagado}} {{monedaPagada}}</span></div>
          <div class="detalle-fila"><span>Estado PayPal</span><span>{{paypalEstado}}</span></div>
          <div class="detalle-fila"><span>Orden PayPal</span><span class="codigo">{{paypalOrderId}}</span></div>
          <div class="detalle-fila"><span>Captura</span><span class="codigo">{{captureId}}</span></div>
          <div class="detalle-fila"><span>Pagado por</span><span>{{payerEmail}}</span></div>
        {{endif hayTransaccion}}
        {{ifnot hayTransaccion}}
          <p class="detalle-nota">Este pedido no tiene una transacción registrada en PayPal.</p>
        {{endifnot hayTransaccion}}
      </aside>
    </div>
    <div class="detalle-acciones">
      <a class="btn-detalle" href="index.php?page=Transacciones_Historial"><i class="fas fa-arrow-left"></i> Mis compras</a>
      {{if esAdmin}}
        <a class="btn-detalle" href="index.php?page=Transacciones_Todas"><i class="fas fa-list"></i> Todas las transacciones</a>
      {{endif esAdmin}}
    </div>
  {{endif hayOrden}}
  {{ifnot hayOrden}}
    <div class="historial-vacio">
      <i class="fas fa-search"></i>
      <p>El pedido no existe o no pertenece a su cuenta.</p>
      <a class="btn-detalle" href="index.php?page=Transacciones_Historial">Volver a mis compras</a>
    </div>
  {{endifnot hayOrden}}
</section>