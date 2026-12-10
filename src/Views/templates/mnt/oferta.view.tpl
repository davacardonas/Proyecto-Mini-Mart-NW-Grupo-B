<section class="admin admin-form">
  <div class="admin-header">
    <h2><i class="fas fa-percent"></i> {{modeDsc}}</h2>
    <a class="btn-admin btn-claro" href="index.php?page=Mnt_Ofertas"><i class="fas fa-arrow-left"></i> Volver a la lista</a>
  </div>

  {{if hayErrores}}
    <div class="admin-msg admin-msg-error">Revise los campos marcados en rojo.</div>
  {{endif hayErrores}}
  {{if esDEL}}
    <div class="admin-msg admin-msg-alerta">La oferta dejará de aplicarse en la tienda y en el carrito. Puede reactivarla después editándola.</div>
  {{endif esDEL}}

  <form class="form-admin form-angosto" method="post" action="index.php?page=Mnt_Oferta&mode={{mode}}&id={{ofertaId}}">
    <input type="hidden" name="xssToken" value="{{xssToken}}" />
    <div class="form-campos">
      <div class="form-campo">
        <label for="productId">Producto *</label>
        <select id="productId" name="productId" {{disabled}}>
          <option value="0">Seleccione un producto...</option>
          {{foreach productos}}
            <option value="{{productId}}" {{selected}}>{{texto}}</option>
          {{endfor productos}}
        </select>
        <span class="form-error">{{errorProductId}}</span>
      </div>

      <div class="form-campo">
        <label for="ofertaPrecio">Precio de oferta (L) *</label>
        <input type="text" id="ofertaPrecio" name="ofertaPrecio" value="{{ofertaPrecio}}" inputmode="decimal" {{readonly}} />
        {{if hayPrecioNormal}}
          <span class="form-nota">Precio normal actual: L {{precioNormal}}</span>
        {{endif hayPrecioNormal}}
        <span class="form-error">{{errorOfertaPrecio}}</span>
      </div>

      <div class="form-fila">
        <div class="form-campo">
          <label for="ofertaInicio">Inicio *</label>
          <input type="datetime-local" id="ofertaInicio" name="ofertaInicio" value="{{ofertaInicio}}" {{readonly}} />
          <span class="form-error">{{errorOfertaInicio}}</span>
        </div>
        <div class="form-campo">
          <label for="ofertaFin">Fin *</label>
          <input type="datetime-local" id="ofertaFin" name="ofertaFin" value="{{ofertaFin}}" {{readonly}} />
          <span class="form-error">{{errorOfertaFin}}</span>
        </div>
      </div>

      <div class="form-campo">
        <label for="ofertaEst">Estado *</label>
        <select id="ofertaEst" name="ofertaEst" {{disabled}}>
          <option value="ACT" {{selACT}}>Activa</option>
          <option value="INA" {{selINA}}>Inactiva</option>
        </select>
        <span class="form-error">{{errorOfertaEst}}</span>
      </div>
    </div>

    <div class="form-acciones">
      {{if esEditable}}
        <button type="submit" class="btn-admin btn-primario"><i class="fas fa-save"></i> Guardar</button>
      {{endif esEditable}}
      {{if esDEL}}
        <button type="submit" class="btn-admin btn-peligro-solido"><i class="fas fa-ban"></i> Confirmar desactivación</button>
      {{endif esDEL}}
      {{if esDSP}}
        <a class="btn-admin btn-primario" href="index.php?page=Mnt_Oferta&mode=UPD&id={{ofertaId}}"><i class="fas fa-pen"></i> Editar</a>
      {{endif esDSP}}
      <a class="btn-admin btn-claro" href="index.php?page=Mnt_Ofertas">Cancelar</a>
    </div>
  </form>
</section>