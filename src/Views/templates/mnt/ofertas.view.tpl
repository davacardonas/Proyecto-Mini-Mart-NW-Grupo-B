<section class="admin">
  <div class="admin-header">
    <h2><i class="fas fa-percent"></i> Ofertas</h2>
    <a class="btn-admin btn-primario" href="index.php?page=Mnt_Oferta&mode=INS"><i class="fas fa-plus"></i> Nueva oferta</a>
  </div>

  {{if hayMensaje}}
    <div class="admin-msg">{{mensaje}}</div>
  {{endif hayMensaje}}

  <form class="admin-filtros" action="index.php" method="get">
    <input type="hidden" name="page" value="Mnt_Ofertas" />
    <select name="situacion" onchange="this.form.submit()">
      <option value="" {{selTodas}}>Todas las ofertas</option>
      <option value="VIG" {{selVIG}}>Vigentes (se ven en la tienda)</option>
      <option value="PRO" {{selPRO}}>Programadas</option>
      <option value="VEN" {{selVEN}}>Vencidas</option>
      <option value="INA" {{selINA}}>Inactivas</option>
    </select>
  </form>

  <p class="admin-conteo">{{total}} oferta(s)</p>

  {{if hayOfertas}}
    <div class="tabla-scroll">
      <table class="tabla-admin">
        <thead>
          <tr>
            <th>Producto</th>
            <th class="num">Precio normal</th>
            <th class="num">Precio oferta</th>
            <th class="num">Descuento</th>
            <th>Inicio</th>
            <th>Fin</th>
            <th>Situación</th>
            <th class="acciones">Acciones</th>
          </tr>
        </thead>
        <tbody>
          {{foreach ofertas}}
            <tr>
              <td>{{productName}}<br /><small class="codigo">SKU {{productSku}}</small></td>
              <td class="num">L {{precioNormal}}</td>
              <td class="num"><strong>L {{precioOferta}}</strong></td>
              <td class="num">{{descuento}}%</td>
              <td>{{inicio}}</td>
              <td>{{fin}}</td>
              <td><span class="estado estado-{{situacionClase}}">{{situacionTexto}}</span></td>
              <td class="acciones">
                <a class="btn-icono" href="index.php?page=Mnt_Oferta&mode=DSP&id={{ofertaId}}" title="Ver"><i class="fas fa-eye"></i></a>
                <a class="btn-icono" href="index.php?page=Mnt_Oferta&mode=UPD&id={{ofertaId}}" title="Editar"><i class="fas fa-pen"></i></a>
                {{if activa}}
                  <a class="btn-icono btn-peligro" href="index.php?page=Mnt_Oferta&mode=DEL&id={{ofertaId}}" title="Desactivar"><i class="fas fa-ban"></i></a>
                {{endif activa}}
              </td>
            </tr>
          {{endfor ofertas}}
        </tbody>
      </table>
    </div>
  {{endif hayOfertas}}
  {{ifnot hayOfertas}}
    <div class="admin-vacio">No hay ofertas con este filtro.</div>
  {{endifnot hayOfertas}}
</section>