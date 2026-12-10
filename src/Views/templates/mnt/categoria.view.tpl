<section class="admin admin-form">
  <div class="admin-header">
    <h2><i class="fas fa-tag"></i> {{modeDsc}}</h2>
    <a class="btn-admin btn-claro" href="index.php?page=Mnt_Categorias"><i class="fas fa-arrow-left"></i> Volver a la lista</a>
  </div>

  {{if hayErrores}}
    <div class="admin-msg admin-msg-error">Revise los campos marcados en rojo.</div>
  {{endif hayErrores}}
  {{if esDEL}}
    <div class="admin-msg admin-msg-alerta">Esta categoría tiene {{productosActivos}} producto(s) activo(s). Al desactivarla, sus productos dejarán de mostrarse en la tienda hasta que la vuelva a activar.</div>
  {{endif esDEL}}

  <form class="form-admin form-angosto" method="post" action="index.php?page=Mnt_Categoria&mode={{mode}}&id={{categoriaId}}">
    <input type="hidden" name="xssToken" value="{{xssToken}}" />
    <div class="form-campos">
      <div class="form-campo">
        <label for="categoriaNombre">Nombre *</label>
        <input type="text" id="categoriaNombre" name="categoriaNombre" value="{{categoriaNombre}}" maxlength="100" {{readonly}} />
        <span class="form-error">{{errorCategoriaNombre}}</span>
      </div>
      {{ifnot esINS}}
        <div class="form-campo">
          <label>Enlace (slug)</label>
          <input type="text" value="{{categoriaSlug}}" readonly />
          <span class="form-nota">Se usa en la dirección index.php?page=Categoria&amp;cat={{categoriaSlug}} y no se puede cambiar.</span>
        </div>
      {{endifnot esINS}}
      {{if esINS}}
        <span class="form-nota">El enlace (slug) se genera automáticamente a partir del nombre. Ejemplo: "Bebidas Frías" → bebidas-frias</span>
      {{endif esINS}}
      <div class="form-campo">
        <label for="categoriaEst">Estado *</label>
        <select id="categoriaEst" name="categoriaEst" {{disabled}}>
          <option value="ACT" {{selACT}}>Activa</option>
          <option value="INA" {{selINA}}>Inactiva</option>
        </select>
        <span class="form-error">{{errorCategoriaEst}}</span>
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
        <a class="btn-admin btn-primario" href="index.php?page=Mnt_Categoria&mode=UPD&id={{categoriaId}}"><i class="fas fa-pen"></i> Editar</a>
      {{endif esDSP}}
      <a class="btn-admin btn-claro" href="index.php?page=Mnt_Categorias">Cancelar</a>
    </div>
  </form>
</section>