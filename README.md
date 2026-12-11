# D' La Finca San José Mini Mart

Tienda en línea de **D' La Finca San José Mini Mart**, una tienda de conveniencia de Juticalpa, Olancho.
Proyecto final de la clase de **Negocios Web**, desarrollado con el framework **simplePHPMvcOop** (PHP + MariaDB) siguiendo el patrón **MVC**.

Categoría del negocio: **productos inventariables** (abarrotes y licores con control de existencias).

🎥 **Video de presentación:** [ver en YouTube](https://youtube.com)

---

## Integrantes – Grupo B

|   Cuenta   |              Nombres                   |
0801200304464 DAVID ALEJANDRO CARDONA SANCHEZ
0801200501670 ERIC FABRIZIO CASTRO LANZA
1003200300497 JEFREY ESTIVEN GONZALES DIAZ
0801200316240 JOSÉ VIDAL CISNEROS MARADIAGA
0801200521928 KASSANDRA DEL ROSARIO HERNANDEZ GALDAMEZ
0801200605500 MAURICIO ANTONIO MARADIAGA PEREZ

---

## Funcionalidades

| Criterio | Qué incluye |
|---|---|
| **Uso de MVC** | Router en `index.php` (`?page=Carpeta_Clase`), controladores en `src/Controllers`, modelos (DAO con PDO y consultas preparadas) en `src/Dao`, vistas con plantillas en `src/Views/templates` |
| **Esquema de seguridad** | Contraseñas con bcrypt + clave secreta; roles y permisos por controlador, por menú y por acción (`usuario`, `roles`, `funciones`, `funciones_roles`); trigger que asigna el rol CLIENTE al registrarse; token en formularios de administración; protección contra XSS y redirecciones externas; bitácora de inicios de sesión e intentos fallidos |
| **Catálogo** | Tienda, categorías, ofertas vigentes, detalle de producto. Administración de productos, categorías y ofertas con lista, búsqueda, filtros, paginación y formulario nuevo /editar/ver/desactivar, incluida la subida de imágenes |
| **Carrito de compra** | Agregar, cambiar cantidad y quitar productos; validación de existencias; precio de oferta automático; ISV 15 %; contador en el encabezado |
| **Pasarela de pago** | PayPal Sandbox: creación de la orden en USD, captura del pago y registro de la transacción; la orden pasa a pagada, se descuenta el inventario y se vacía la carretilla en una sola transacción de base de datos |
| **Histórico de transacciones** | "Mis compras" (cada cliente ve solo las suyas, con detalle y datos de PayPal) y "Todas las transacciones" para el administrador, con filtro por estado y total vendido |

---

## Requisitos

- [XAMPP](https://www.apachefriends.org/) con **PHP 7.4 o superior** y **MariaDB / MySQL** (Apache y MySQL encendidos)
- [Composer](https://getcomposer.org/)
- Extensiones de PHP `pdo_mysql` y `curl` habilitadas (vienen activas en XAMPP)
- Una cuenta de desarrollador de [PayPal](https://developer.paypal.com/) (gratis) para probar los pagos

---

## Instalación

### 1. Clonar el repositorio dentro de `htdocs`
```bash
cd C:\xampp\htdocs
git clone https://github.com/USUARIO/Proyecto-Mini-Mart-NW-Grupo-B.git
cd Proyecto-Mini-Mart-NW-Grupo-B
```
> La carpeta debe llamarse **`Proyecto-Mini-Mart-NW-Grupo-B`**. Si se usa otro nombre, hay que cambiar `BASE_DIR` en el paso 4.

### 2. Generar el autoload de Composer

```bash
composer install
```
Crea la carpeta `vendor/`, que no se incluye en el repositorio.

### 3. Crear la base de datos

En **phpMyAdmin** (`http://localhost/phpmyadmin`) → clic en el servidor (sin seleccionar ninguna base) → **Importar** → seleccionar **`docs/scripts/minimart_dlafinca.sql`** → **Importar**.


O desde la terminal:

```bash
cmd /c "C:\xampp\mysql\bin\mysql.exe -u root --default-character-set=utf8mb4 < docs\scripts\minimart_dlafinca.sql"
```
El script crea la base `minimart_dlafinca` con todas las tablas, vistas, el trigger, roles y permisos, el catálogo de productos con sus ofertas y los usuarios de prueba.

### 4. Configurar `parameters.env`

Copiar el archivo de ejemplo y renombrar la copia:

```bash
copy renameTo_parameters.env parameters.env
```

Revisar en `parameters.env`:

```
DB_USER = root
DB_PSWD =
DB_DATABASE = minimart_dlafinca
BASE_DIR = /Proyecto-Mini-Mart-NW-Grupo-B
PWD_HASH = ChangeThisSecretAsap
PAYPAL_CLIENT_ID = (Client ID del sandbox)
PAYPAL_CLIENT_SECRET = (Secret del sandbox)
PAYPAL_CLIENT_ENV = DEV
USD_RATE = 26.5
```

### 5. Abrir el sitio

`http://localhost/Proyecto-Mini-Mart-NW-Grupo-B/index.php`

## Enlace al hosting de infinityfree
`https://dlafinca-minimart.infinityfreeapp.com/?i=1`
---

## Usuarios de prueba

| Rol | Correo | Contraseña |

| Administrador | `admin@minimart.hn` | `Admin2026!` |
| Cliente | `cliente@minimart.hn` | `Cliente2026!` |

El administrador ve en el menú de usuario: **Productos, Categorías, Ofertas, Mis compras y Todas las transacciones**.
También se puede crear una cuenta nueva desde **Crear Cuenta**; recibe automáticamente el rol CLIENTE.

---

## Probar el pago con PayPal Sandbox
1. En [developer.paypal.com](https://developer.paypal.com/) (modo **Sandbox**) → **Apps & Credentials** → **Create App** (tipo *Merchant*). Copiar el **Client ID** y el **Secret** a `parameters.env`.
2. En **Testing Tools → Sandbox Accounts**, anotar el correo y la contraseña de la cuenta **Personal** (`...@personal.example.com`).
3. En la tienda, iniciar sesión como cliente → agregar productos → **Carrito → Pagar** → botón de PayPal → iniciar sesión con la cuenta Personal del sandbox → pagar.
4. La compra aparece en **Mis compras** como **Pagada**, y el inventario se descuenta.

---

## Base de datos

| Archivo en `docs/scripts` | Contenido |
|---|---|
| **`minimart_dlafinca.sql`** | **Export completo: es el que se importa** |
| `minimart_database.sql` | Estructura comentada tabla por tabla |
| `datos_productos.sql` | Datos del catálogo: categorías, productos y ofertas |
| `usuarios_demo.sql` | Usuarios de prueba |

**Tablas principales:** `usuario`, `roles`, `roles_usuarios`, `funciones`, `funciones_roles`, `bitacora`, `categorias`, `products`, `ofertas`, `carretilla`, `carretillaanon`, `ordenes`, `ordenes_detalle`, `transacciones`.
**Vistas:** `vw_ofertas_vigentes`, `vw_historial_transacciones`. **Trigger:** `tr_usuario_rol_cliente`.

---

## Estructura del proyecto

```
├── index.php                 Router: ?page=Carpeta_Clase → Controllers\Carpeta\Clase
├── nav.config.json           Opciones del menú (se muestran según el rol)
├── docs/scripts/             Scripts de la base de datos
├── public/
│   ├── css/                  Estilos
│   └── imgs/productos/       Imágenes de los productos ({SKU}.jpg)
└── src/
    ├── Controllers/          Controladores (públicos y PrivateController)
    │   ├── Checkout/         Pago con PayPal
    │   ├── Mnt/              Administración: productos, categorías, ofertas
    │   ├── Sec/              Login, registro, logout
    │   └── Transacciones/    Histórico de compras
    ├── Dao/                  Modelos: acceso a datos con PDO
    ├── Utilities/            Seguridad, contexto, PayPal
    └── Views/templates/      Vistas y plantillas (layouts y parciales)
```