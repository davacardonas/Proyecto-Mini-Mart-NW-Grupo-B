<section class="admin">
  <div class="admin-header">
    <h2><i class="fas fa-boxes"></i> Productos</h2>
    {{if puedeCrear}}
      <a class="btn-admin btn-primario" href="index.php?page=Mnt_Producto&mode=INS"><i class="fas fa-plus"></i> Nuevo producto</a>
    {{endif puedeCrear}}
  </div>

  {{if hayMensaje}}
    <div class="admin-msg">{{mensaje}}</div>
  {{endif hayMensaje}}

  <form class="admin-filtros" action="index.php" method="get">
    <input type="hidden" name="page" value="Mnt_Productos" />
    <input type="text" name="buscar" value="{{buscar}}" placeholder="Buscar por nombre, SKU o código de barras" />
    <select name="categoria">
      <option value="0">Todas las categorías</option>
      {{foreach categorias}}
        <option value="{{categoriaId}}" {{selected}}>{{categoriaNombre}}</option>
      {{endfor categorias}}
    </select>
    <select name="estado">
      <option value="" {{selEstTodos}}>Todos los estados</option>
      <option value="ACT" {{selEstACT}}>Activos</option>
      <option value="INA" {{selEstINA}}>Inactivos</option>
    </select>
    <button type="submit" class="btn-admin"><i class="fas fa-search"></i> Filtrar</button>
    <a class="btn-admin btn-claro" href="index.php?page=Mnt_Productos">Limpiar</a>
  </form>

  <p class="admin-conteo">{{total}} producto(s) &middot; Página {{pagina}} de {{totalPaginas}}</p>

  {{if hayProductos}}
    <div class="tabla-scroll">
      <table class="tabla-admin">
        <thead>
          <tr>
            <th></th>
            <th>SKU</th>
            <th>Producto</th>
            <th>Categoría</th>
            <th class="num">Precio</th>
            <th class="num">Stock</th>
            <th>Estado</th>
            <th class="acciones">Acciones</th>
          </tr>
        </thead>
        <tbody>
          {{foreach productos}}
            <tr>
              <td><img class="admin-thumb" src="{{~BASE_DIR}}/{{productImgUrl}}" alt="" onerror="this.onerror=null;this.src='{{~BASE_DIR}}/public/imgs/productos/sin-imagen.svg';" /></td>
              <td class="codigo">{{productSku}}</td>
              <td>{{productName}}</td>
              <td>{{categoriaNombre}}</td>
              <td class="num">L {{precio}}</td>
              <td class="num">{{productStock}}{{if agotado}} <span class="etiqueta-agotado">Agotado</span>{{endif agotado}}</td>
              <td><span class="estado estado-{{estadoClase}}">{{estadoTexto}}</span></td>
              <td class="acciones">
                <a class="btn-icono" href="index.php?page=Mnt_Producto&mode=DSP&id={{productId}}" title="Ver"><i class="fas fa-eye"></i></a>
                {{if ~puedeEditar}}
                  <a class="btn-icono" href="index.php?page=Mnt_Producto&mode=UPD&id={{productId}}" title="Editar"><i class="fas fa-pen"></i></a>
                {{endif ~puedeEditar}}
                {{if ~puedeDesactivar}}
                  {{if activo}}
                    <a class="btn-icono btn-peligro" href="index.php?page=Mnt_Producto&mode=DEL&id={{productId}}" title="Desactivar"><i class="fas fa-ban"></i></a>
                  {{endif activo}}
                {{endif ~puedeDesactivar}}
              </td>
            </tr>
          {{endfor productos}}
        </tbody>
      </table>
    </div>
  {{endif hayProductos}}
  {{ifnot hayProductos}}
    <div class="admin-vacio">No se encontraron productos con estos filtros.</div>
  {{endifnot hayProductos}}

  {{if hayPaginas}}
    <nav class="paginacion">
      {{if hayAnterior}}
        <a href="index.php?page=Mnt_Productos&pagina={{paginaAnterior}}{{filtrosUrl}}">&laquo; Anterior</a>
      {{endif hayAnterior}}
      {{foreach paginas}}
        <a class="{{claseActual}}" href="index.php?page=Mnt_Productos&pagina={{numero}}{{~filtrosUrl}}">{{numero}}</a>
      {{endfor paginas}}
      {{if haySiguiente}}
        <a href="index.php?page=Mnt_Productos&pagina={{paginaSiguiente}}{{filtrosUrl}}">Siguiente &raquo;</a>
      {{endif haySiguiente}}
    </nav>
  {{endif hayPaginas}}
</section>