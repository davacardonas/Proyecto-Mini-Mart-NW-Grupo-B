<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{SITE_TITLE}}</title>
  <link rel="preconnect" href="https://fonts.gstatic.com">
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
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
</head>
<body>
  <header class="site-header">
    <div class="top-bar">
      <a class="brand" href="index.php?page=Index">
        <span class="brand-icon"><i class="fas fa-store"></i></span>
        <span class="brand-text"><small>Mini Mart</small>D' La Finca San José</span>
      </a>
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
  <footer>
    <div>Todo los Derechos Reservados {{~CURRENT_YEAR}} &copy;</div>
  </footer>
  {{foreach EndScripts}}
    <script src="{{~BASE_DIR}}/{{this}}"></script>
  {{endfor EndScripts}}
</body>
</html>
