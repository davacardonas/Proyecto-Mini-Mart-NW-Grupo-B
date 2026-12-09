<div class="inicio">

  <section class="hero-inicio" aria-labelledby="hero-titulo">
    <div class="inicio-wrap hero-grid">
      <div class="hero-texto">
        <span class="eyebrow"><i class="fas fa-leaf" aria-hidden="true"></i> Juticalpa, Olancho</span>
        <h1 id="hero-titulo">Todo lo que su hogar necesita, <em>con la calidad que merece.</em></h1>
        <p class="hero-sub">Abarrotes, licores y ofertas de la semana en un solo lugar. Precios claros, compra sencilla y atención en la que puede confiar.</p>

        <form class="hero-buscador" action="index.php" method="get" role="search">
          <input type="hidden" name="page" value="Tienda" />
          <label for="hero-q" class="sr-only">Buscar productos</label>
          <i class="fas fa-search" aria-hidden="true"></i>
          <input id="hero-q" type="search" name="q" placeholder="Buscar productos…" autocomplete="off" />
          <button type="submit">Buscar</button>
        </form>

        <div class="hero-botones">
          <a class="btn-inicio btn-inicio-primario" href="index.php?page=Tienda"><i class="fas fa-store" aria-hidden="true"></i> Ver toda la tienda</a>
          <a class="btn-inicio btn-inicio-claro" href="index.php?page=Ofertas"><i class="fas fa-tags" aria-hidden="true"></i> Ofertas de la semana</a>
        </div>
      </div>

      <div class="hero-visual">
        <div class="hero-marco">
          <img src="{{~BASE_DIR}}/public/imgs/Paginas/fondo1.jpg" alt="Interior de Mini Mart con pasillos ordenados y productos a la vista" />
        </div>
        <div class="hero-tarjeta">
          <span class="hero-tarjeta-icono"><i class="fas fa-shield-alt" aria-hidden="true"></i></span>
          <span><strong>Compra segura</strong>Pague con tarjeta o PayPal con total tranquilidad.</span>
        </div>
      </div>
    </div>
  </section>

  <section class="confianza" aria-label="Por qué elegirnos">
    <ul class="inicio-wrap confianza-lista">
      <li><i class="fas fa-medal" aria-hidden="true"></i><span><strong>Calidad seleccionada</strong>Productos escogidos con cuidado.</span></li>
      <li><i class="fas fa-hand-holding-usd" aria-hidden="true"></i><span><strong>Precios claros</strong>Sin sorpresas al pagar.</span></li>
      <li><i class="fas fa-lock" aria-hidden="true"></i><span><strong>Pago protegido</strong>Sus datos siempre seguros.</span></li>
      <li><i class="fas fa-headset" aria-hidden="true"></i><span><strong>Atención cercana</strong>Estamos para ayudarle.</span></li>
    </ul>
  </section>

  <section class="seccion" aria-labelledby="t-categorias">
    <div class="inicio-wrap">
      <div class="seccion-cabecera">
        <span class="eyebrow eyebrow-rojo">Explore</span>
        <h2 id="t-categorias">Compre por categoría</h2>
        <p>Encuentre rápido lo que busca.</p>
      </div>
      <div class="categorias-grid">
        <a class="categoria-tile" href="index.php?page=Categoria&amp;cat=abarrotes">
          <img src="{{~BASE_DIR}}/public/imgs/Paginas/fondo_abarrotes.jpg" alt="" loading="lazy" />
          <span class="categoria-tile-info">
            <strong>Abarrotes</strong>
            <small>{{totalAbarrotes}} productos</small>
            <span class="categoria-tile-ir">Ver categoría <i class="fas fa-arrow-right" aria-hidden="true"></i></span>
          </span>
        </a>
        <a class="categoria-tile" href="index.php?page=Categoria&amp;cat=licores">
          <img src="{{~BASE_DIR}}/public/imgs/Paginas/fondo_licores.jpg" alt="" loading="lazy" />
          <span class="categoria-tile-info">
            <strong>Licores</strong>
            <small>{{totalLicores}} productos</small>
            <span class="categoria-tile-ir">Ver categoría <i class="fas fa-arrow-right" aria-hidden="true"></i></span>
          </span>
        </a>
        <a class="categoria-tile" href="index.php?page=Ofertas">
          <img src="{{~BASE_DIR}}/public/imgs/Paginas/fondo_ofertas.jpg" alt="" loading="lazy" />
          <span class="categoria-tile-info">
            <strong>Ofertas</strong>
            <small>{{totalOfertas}} productos con descuento</small>
            <span class="categoria-tile-ir">Ver ofertas <i class="fas fa-arrow-right" aria-hidden="true"></i></span>
          </span>
        </a>
      </div>
    </div>
  </section>

  {{if hayFlash}}
    <div class="inicio-wrap"><p class="flash-carrito">{{flash}} <a href="index.php?page=Carrito">Ver carrito</a></p></div>
  {{endif hayFlash}}

  {{if hayOfertas}}
  <section class="seccion seccion-crema" aria-labelledby="t-ofertas">
    <div class="inicio-wrap">
      <div class="seccion-cabecera seccion-cabecera-fila">
        <div>
          <span class="eyebrow eyebrow-rojo">Ahorre hoy</span>
          <h2 id="t-ofertas">Ofertas de la semana</h2>
        </div>
        <a class="ver-todo" href="index.php?page=Ofertas">Ver todas las ofertas <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
      </div>
      <div class="product-grid">
        {{foreach ofertas}}
          {{include partials/productcard}}
        {{endfor ofertas}}
      </div>
    </div>
  </section>
  {{endif hayOfertas}}

  {{if hayDestacados}}
  <section class="seccion" aria-labelledby="t-destacados">
    <div class="inicio-wrap">
      <div class="seccion-cabecera seccion-cabecera-fila">
        <div>
          <span class="eyebrow eyebrow-rojo">Selección para usted</span>
          <h2 id="t-destacados">Productos destacados</h2>
        </div>
        <a class="ver-todo" href="index.php?page=Tienda">Ver los {{totalProductos}} productos <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
      </div>
      <div class="product-grid">
        {{foreach destacados}}
          {{include partials/productcard}}
        {{endfor destacados}}
      </div>
    </div>
  </section>
  {{endif hayDestacados}}

  <section class="pasos" aria-labelledby="t-pasos">
    <div class="inicio-wrap">
      <div class="seccion-cabecera seccion-cabecera-centro">
        <span class="eyebrow eyebrow-claro">Muy fácil</span>
        <h2 id="t-pasos">Comprar en tres pasos</h2>
      </div>
      <ol class="pasos-lista">
        <li><span class="paso-num">1</span><strong>Elija sus productos</strong><span>Explore la tienda o use el buscador.</span></li>
        <li><span class="paso-num">2</span><strong>Agréguelos al carrito</strong><span>Revise cantidades y precios con calma.</span></li>
        <li><span class="paso-num">3</span><strong>Pague con seguridad</strong><span>Con tarjeta o PayPal, de forma protegida.</span></li>
      </ol>
    </div>
  </section>

  <section class="cierre" aria-labelledby="t-cierre">
    <div class="inicio-wrap cierre-grid">
      <div>
        <h2 id="t-cierre">Un mini mart de confianza, en el corazón de Juticalpa</h2>
        <p>Conozca quiénes somos y cómo cuidamos cada compra de nuestros clientes.</p>
      </div>
      <a class="btn-inicio btn-inicio-primario" href="index.php?page=AcercaDe">Conocer más sobre nosotros</a>
    </div>
  </section>

</div>
