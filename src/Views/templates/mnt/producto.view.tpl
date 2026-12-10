<section class="admin admin-form">
  <div class="admin-header">
    <h2><i class="fas fa-box"></i> {{modeDsc}}</h2>
    <a class="btn-admin btn-claro" href="index.php?page=Mnt_Productos"><i class="fas fa-arrow-left"></i> Volver a la lista</a>
  </div>

  {{if hayErrores}}
    <div class="admin-msg admin-msg-error">Revise los campos marcados en rojo.</div>
  {{endif hayErrores}}
  {{if esDEL}}
    <div class="admin-msg admin-msg-alerta">El producto dejará de mostrarse en la tienda, pero se conserva en el historial de compras. Puede reactivarlo después editándolo.</div>
  {{endif esDEL}}

  <form class="form-admin" method="post" action="index.php?page=Mnt_Producto&mode={{mode}}&id={{productId}}" enctype="multipart/form-data">
    <input type="hidden" name="xssToken" value="{{xssToken}}" />

    <div class="form-grid">
      <div class="form-imagen">
        <img src="{{~BASE_DIR}}/{{imagenVista}}" alt="Imagen del producto" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" />
        {{if esEditable}}
          <label for="productImg">Cambiar imagen (JPG, PNG o WEBP, máx. 2 MB)</label>
          <input type="file" id="productImg" name="productImg" accept="image/jpeg,image/png,image/webp" />
          <span class="form-error">{{errorProductImg}}</span>
        {{endif esEditable}}
      </div>

      <div class="form-campos">
        <div class="form-fila">
          <div class="form-campo">
            <label for="productSku">SKU *</label>
            <input type="text" id="productSku" name="productSku" value="{{productSku}}" maxlength="30" {{readonly}} />
            <span class="form-error">{{errorProductSku}}</span>
          </div>
          <div class="form-campo">
            <label for="productBarcode">Código de barras</label>
            <input type="text" id="productBarcode" name="productBarcode" value="{{productBarcode}}" maxlength="30" {{readonly}} />
            <span class="form-error">{{errorProductBarcode}}</span>
          </div>
        </div>

        <div class="form-campo">
          <label for="productName">Nombre *</label>
          <input type="text" id="productName" name="productName" value="{{productName}}" maxlength="255" {{readonly}} />
          <span class="form-error">{{errorProductName}}</span>
        </div>

        <div class="form-campo">
          <label for="productDescription">Descripción</label>
          <textarea id="productDescription" name="productDescription" rows="3" maxlength="2000" {{readonly}}>{{productDescription}}</textarea>
          <span class="form-error">{{errorProductDescription}}</span>
        </div>

        <div class="form-fila">
          <div class="form-campo">
            <label for="categoriaId">Categoría *</label>
            <select id="categoriaId" name="categoriaId" {{disabled}}>
              <option value="0">Seleccione...</option>
              {{foreach categorias}}
                <option value="{{categoriaId}}" {{selected}}>{{categoriaNombre}}</option>
              {{endfor categorias}}
            </select>
            <span class="form-error">{{errorCategoriaId}}</span>
          </div>
          <div class="form-campo">
            <label for="productStatus">Estado *</label>
            <select id="productStatus" name="productStatus" {{disabled}}>
              <option value="ACT" {{selACT}}>Activo</option>
              <option value="INA" {{selINA}}>Inactivo</option>
            </select>
            <span class="form-error">{{errorProductStatus}}</span>
          </div>
        </div>

        <div class="form-fila form-fila-3">
          <div class="form-campo">
            <label for="productCost">Costo (L) *</label>
            <input type="text" id="productCost" name="productCost" value="{{productCost}}" inputmode="decimal" {{readonly}} />
            <span class="form-error">{{errorProductCost}}</span>
          </div>
          <div class="form-campo">
            <label for="productPrice">Precio de venta (L) *</label>
            <input type="text" id="productPrice" name="productPrice" value="{{productPrice}}" inputmode="decimal" {{readonly}} />
            <span class="form-error">{{errorProductPrice}}</span>
          </div>
          <div class="form-campo">
            <label for="productStock">Cantidad en inventario *</label>
            <input type="text" id="productStock" name="productStock" value="{{productStock}}" inputmode="numeric" {{readonly}} />
            <span class="form-error">{{errorProductStock}}</span>
          </div>
        </div>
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
        {{if puedeEditar}}
          <a class="btn-admin btn-primario" href="index.php?page=Mnt_Producto&mode=UPD&id={{productId}}"><i class="fas fa-pen"></i> Editar</a>
        {{endif puedeEditar}}
      {{endif esDSP}}
      <a class="btn-admin btn-claro" href="index.php?page=Mnt_Productos">Cancelar</a>
    </div>
  </form>
</section>