<section class="admin">
  <div class="admin-header">
    <h2><i class="fas fa-tags"></i> Categorías</h2>
    <a class="btn-admin btn-primario" href="index.php?page=Mnt_Categoria&mode=INS"><i class="fas fa-plus"></i> Nueva categoría</a>
  </div>

  {{if hayMensaje}}
    <div class="admin-msg">{{mensaje}}</div>
  {{endif hayMensaje}}

  <form class="admin-filtros" action="index.php" method="get">
    <input type="hidden" name="page" value="Mnt_Categorias" />
    <select name="estado" onchange="this.form.submit()">
      <option value="" {{selEstTodos}}>Todos los estados</option>
      <option value="ACT" {{selEstACT}}>Activas</option>
      <option value="INA" {{selEstINA}}>Inactivas</option>
    </select>
  </form>

  <p class="admin-conteo">{{total}} categoría(s)</p>

  {{if hayCategorias}}
    <div class="tabla-scroll">
      <table class="tabla-admin">
        <thead>
          <tr>
            <th>Categoría</th>
            <th>Enlace (slug)</th>
            <th class="num">Productos activos</th>
            <th class="num">Total productos</th>
            <th>Estado</th>
            <th class="acciones">Acciones</th>
          </tr>
        </thead>
        <tbody>
          {{foreach categorias}}
            <tr>
              <td>{{categoriaNombre}}</td>
              <td class="codigo">{{categoriaSlug}}</td>
              <td class="num">{{productosActivos}}</td>
              <td class="num">{{totalProductos}}</td>
              <td><span class="estado estado-{{estadoClase}}">{{estadoTexto}}</span></td>
              <td class="acciones">
                <a class="btn-icono" href="index.php?page=Mnt_Categoria&mode=DSP&id={{categoriaId}}" title="Ver"><i class="fas fa-eye"></i></a>
                <a class="btn-icono" href="index.php?page=Mnt_Categoria&mode=UPD&id={{categoriaId}}" title="Editar"><i class="fas fa-pen"></i></a>
                {{if activa}}
                  <a class="btn-icono btn-peligro" href="index.php?page=Mnt_Categoria&mode=DEL&id={{categoriaId}}" title="Desactivar"><i class="fas fa-ban"></i></a>
                {{endif activa}}
              </td>
            </tr>
          {{endfor categorias}}
        </tbody>
      </table>
    </div>
  {{endif hayCategorias}}
  {{ifnot hayCategorias}}
    <div class="admin-vacio">No hay categorías con este filtro.</div>
  {{endifnot hayCategorias}}
</section>