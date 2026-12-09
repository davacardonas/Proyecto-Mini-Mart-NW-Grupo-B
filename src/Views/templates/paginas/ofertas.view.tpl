<div class="inicio ofertas-pagina">

  <section class="ofertas-banner" aria-labelledby="ofertas-titulo">
    <div class="inicio-wrap ofertas-banner-grid">
      <div class="ofertas-banner-texto">
        <span class="eyebrow eyebrow-claro"><i class="fas fa-tags" aria-hidden="true"></i> Ahorre en cada compra</span>
        <h1 id="ofertas-titulo">Ofertas <em>de la semana</em></h1>
        <p>Los mejores precios en abarrotes y licores, con el descuento ya aplicado. Aproveche mientras estén vigentes.</p>
        <span class="ofertas-contador"><strong>{{cantidadOfertas}}</strong> productos con descuento</span>
      </div>
      <div class="ofertas-banner-img">
        <img src="{{~BASE_DIR}}/public/imgs/Paginas/fondo_ofertas.jpg" alt="Persona sosteniendo una bolsa con el símbolo de porcentaje" />
      </div>
    </div>
  </section>

  <section class="seccion catalogo-ofertas" data-pagina-productos aria-label="Productos en oferta">
    <div class="inicio-wrap">
      {{if hayFlash}}
        <p class="flash-carrito">{{flash}} <a href="index.php?page=Carrito">Ver carrito</a></p>
      {{endif hayFlash}}
      {{if hayProductos}}
        <div class="product-grid">
          {{foreach productos}}
            {{include partials/productcard}}
          {{endfor productos}}
        </div>
      {{endif hayProductos}}
      {{ifnot hayProductos}}
        <div class="ofertas-vacio">
          <span class="ofertas-vacio-icono"><i class="fas fa-tags" aria-hidden="true"></i></span>
          <h2>Por ahora no hay ofertas vigentes</h2>
          <p>Estamos preparando nuevos descuentos. Mientras tanto, puede ver todos nuestros productos.</p>
          <a class="btn-inicio btn-inicio-primario" href="index.php?page=Tienda">Ver toda la tienda</a>
        </div>
      {{endifnot hayProductos}}
    </div>
  </section>

</div>
