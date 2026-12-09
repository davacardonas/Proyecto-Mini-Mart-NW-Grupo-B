<section class="historial">
  <div class="catalogo-header">
    <h2><i class="fas fa-chart-line"></i> Todas las transacciones</h2>
    <form class="filtro-estado" action="index.php" method="get">
      <input type="hidden" name="page" value="Transacciones_Todas" />
      <label for="estado">Estado</label>
      <select id="estado" name="estado" onchange="this.form.submit()">
        <option value="" {{selTodos}}>Todos</option>
        <option value="PAG" {{selPAG}}>Pagadas</option>
        <option value="CAN" {{selCAN}}>Canceladas</option>
        <option value="ERR" {{selERR}}>Con error</option>
      </select>
    </form>
  </div>
  <div class="resumen-ventas">
    <div class="resumen-caja"><span>Ventas pagadas</span><strong>{{ventasPagadas}}</strong></div>
    <div class="resumen-caja"><span>Total vendido</span><strong>L {{montoVendido}}</strong></div>
    <div class="resumen-caja"><span>Mostrando</span><strong>{{totalCompras}}</strong></div>
  </div>
  {{if hayCompras}}
    <div class="tabla-scroll">
      <table class="tabla-historial">
        <thead>
          <tr>
            <th>Pedido</th>
            <th>Fecha</th>
            <th>Cliente</th>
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
              <td>{{username}}<br /><small>{{useremail}}</small></td>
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
      <i class="fas fa-inbox"></i>
      <p>No hay transacciones con este filtro.</p>
    </div>
  {{endifnot hayCompras}}
</section>