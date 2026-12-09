<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{SITE_TITLE}}</title>
  <link rel="preconnect" href="https://fonts.gstatic.com">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,600&family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
  <link rel="stylesheet" href="{{BASE_DIR}}/public/css/appstyle.css" />
  <link rel="stylesheet" href="{{BASE_DIR}}/public/css/navbar.css" />
  <link rel="stylesheet" href="{{BASE_DIR}}/public/css/catalogo.css" />
  {{foreach SiteLinks}}
    <link rel="stylesheet" href="{{~BASE_DIR}}/{{this}}" />
  {{endfor SiteLinks}}
  {{foreach BeginScripts}}
    <script src="{{~BASE_DIR}}/{{this}}"></script>
  {{endfor BeginScripts}}
  <style>
  .buscador-productos {
    display: none;
    align-items: center;
    flex: 1 1 260px;
    min-width: 0;
    max-width: 460px;
    margin: 0 20px;
    padding: 3px;
    border: 1px solid #cbd2dd;
    border-radius: 999px;
    background: #fff;
  }

  body:has(main [data-pagina-productos]) .buscador-productos {
    display: flex;
  }

  .buscador-productos:focus-within {
    outline: 2px solid #142956;
    outline-offset: 2px;
  }

  .buscador-productos input[type="search"] {
    flex: 1;
    min-width: 0;
    margin: 0;
    padding: 8px 12px;
    border: 0;
    border-radius: 999px;
    background: transparent;
    outline: none;
  }

  .buscador-productos button {
    flex: 0 0 42px;
    height: 36px;
    margin: 0;
    padding: 0;
    border: 0;
    border-radius: 999px;
    background: #142956;
    color: #fff;
    cursor: pointer;
  }

  @media (max-width: 760px) {
    body:has(main [data-pagina-productos]) .site-header .top-bar {
      flex-wrap: wrap;
    }

    .buscador-productos {
      order: 1;
      flex-basis: 100%;
      max-width: none;
      margin: 8px 0 0;
    }
  }
</style>
</head>
<body>
  <header class="site-header">
    <div class="top-bar">
      <a class="brand" href="index.php?page=Index">
        <span class="brand-icon"><i class="fas fa-store"></i></span>
        <span class="brand-text"><small>Mini Mart</small>D' La Finca San José</span>
      </a>
      <form action="index.php" method="get" role="search" class="buscador-productos">
        <input type="hidden" name="page" value="Tienda" />
        <input type="search" name="q" placeholder="Buscar productos…"
              aria-label="Buscar productos por nombre" />
        <button type="submit" aria-label="Buscar">
          <i class="fas fa-search" aria-hidden="true"></i>
        </button>
      </form>
      <div class="header-actions">
        {{with login}}
        <span class="username-text">Hola, {{userName}}</span>
        {{endwith login}}
        <a class="action-icon cart-link" href="index.php?page=Carrito" title="Ver mi carrito"><i class="fas fa-shopping-cart"></i>{{if hayCartCount}}<span class="cart-badge">{{cartCount}}</span>{{endif hayCartCount}}</a>
        <div class="dropdown user-menu">
          <button type="button" class="action-icon dropdown-toggle" title="Mi cuenta"><i class="far fa-user"></i> <i class="fas fa-chevron-down small"></i></button>
          <ul class="dropdown-menu dropdown-right">
            {{foreach NAVIGATION}}
              <li><a href="{{nav_url}}">{{nav_label}}</a></li>
            {{endfor NAVIGATION}}
            <li><a href="index.php?page=sec_logout"><i class="fas fa-sign-out-alt"></i>&nbsp;Salir</a></li>
          </ul>
        </div>
      </div>
    </div>
    {{include partials/mainnav}}
  </header>
  <main>
  {{{page_content}}}
  </main>
  <footer class="site-footer">
    <div class="footer-inner">
      <div class="footer-brand">
        <span class="footer-logo"><i class="fas fa-store" aria-hidden="true"></i></span>
        <span><strong>Mini Mart</strong>D' La Finca San José</span>
      </div>
      <nav class="footer-links" aria-label="Enlaces del pie de página">
        <a href="index.php?page=Tienda">Tienda</a>
        <a href="index.php?page=Ofertas">Ofertas</a>
        <a href="index.php?page=Categoria&amp;cat=abarrotes">Abarrotes</a>
        <a href="index.php?page=Categoria&amp;cat=licores">Licores</a>
        <a href="index.php?page=AcercaDe">Acerca de Nosotros</a>
      </nav>
    </div>
    <div class="footer-copy">Todos los derechos reservados {{~CURRENT_YEAR}} &copy; Mini Mart D' La Finca San José · Juticalpa, Olancho</div>
  </footer>
  {{foreach EndScripts}}
    <script src="{{~BASE_DIR}}/{{this}}"></script>
  {{endfor EndScripts}}
</body>
</html>
