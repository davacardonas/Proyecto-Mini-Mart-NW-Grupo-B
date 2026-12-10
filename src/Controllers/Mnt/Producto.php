<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Productos as DaoProductos;

class Producto extends PrivateController
{
    /** Carpeta donde se guardan las imágenes de los productos */
    const CARPETA_IMG = "public/imgs/productos/";
    /** Tamaño máximo de imagen: 2 MB */
    const MAX_IMG = 2097152;

    private $modos = array(
        "INS" => "Nuevo producto",
        "UPD" => "Editar producto",
        "DSP" => "Detalle del producto",
        "DEL" => "Desactivar producto"
    );

    /** Funcionalidad (tabla funciones) que necesita cada modo */
    private $permisos = array(
        "INS" => "Mnt_Productos_New",
        "UPD" => "Mnt_Productos_Update",
        "DEL" => "Mnt_Productos_Delete"
    );

    private $mode = "DSP";
    private $productId = 0;
    private $producto = array(
        "productSku" => "",
        "productBarcode" => "",
        "productName" => "",
        "productDescription" => "",
        "categoriaId" => 0,
        "productCost" => "0.00",
        "productPrice" => "0.00",
        "productImgUrl" => "",
        "productStock" => 0,
        "productStatus" => "ACT"
    );
    private $errores = array();

    public function run() :void
    {
        $this->_leerModo();

        if ($this->isPostBack()) {
            $this->_validarToken();
            if ($this->mode === "DEL") {
                DaoProductos::desactivar($this->productId);
                $this->_volverALista("Producto desactivado correctamente.");
            }
            $this->_leerFormulario();
            $this->_validar();
            if (count($this->errores) === 0) {
                $this->_guardarImagen();
            }
            if (count($this->errores) === 0) {
                if ($this->mode === "INS") {
                    DaoProductos::insertar($this->producto);
                    $this->_volverALista("Producto creado correctamente.");
                } else {
                    DaoProductos::actualizar($this->productId, $this->producto);
                    $this->_volverALista("Producto actualizado correctamente.");
                }
            }
        }

        $this->_mostrarVista();
    }

    /**
     * Lee el modo y el id de la URL, revisa el permiso y carga el producto
     */
    private function _leerModo()
    {
        $mode = isset($_GET["mode"]) ? strtoupper($_GET["mode"]) : "DSP";
        if (!isset($this->modos[$mode])) {
            $this->_volverALista("Modo de formulario no válido.");
        }
        $this->mode = $mode;

        if (isset($this->permisos[$mode]) && !$this->isFeatureAutorized($this->permisos[$mode])) {
            throw new \Controllers\PrivateNoAuthException();
        }

        if ($mode !== "INS") {
            $this->productId = isset($_GET["id"]) ? intval($_GET["id"]) : 0;
            $registro = DaoProductos::getProductoById($this->productId);
            if (!$registro) {
                $this->_volverALista("El producto no existe.");
            }
            foreach ($this->producto as $campo => $valor) {
                $this->producto[$campo] = $registro[$campo] === null ? "" : $registro[$campo];
            }
        }
    }

    /**
     * Toma los valores enviados por el formulario
     * strip_tags quita cualquier etiqueta HTML que se intente guardar
     */
    private function _leerFormulario()
    {
        $texto = function ($campo) {
            return isset($_POST[$campo]) ? trim(strip_tags($_POST[$campo])) : "";
        };
        $this->producto["productSku"] = $texto("productSku");
        $this->producto["productBarcode"] = $texto("productBarcode");
        $this->producto["productName"] = $texto("productName");
        $this->producto["productDescription"] = $texto("productDescription");
        $this->producto["categoriaId"] = intval($texto("categoriaId"));
        $this->producto["productCost"] = str_replace(",", "", $texto("productCost"));
        $this->producto["productPrice"] = str_replace(",", "", $texto("productPrice"));
        $this->producto["productStock"] = $texto("productStock");
        $this->producto["productStatus"] = $texto("productStatus");
    }

    /**
     * Reglas de negocio del producto.
     */
    private function _validar()
    {
        $p = &$this->producto;

        if ($p["productSku"] === "") {
            $this->errores["productSku"] = "El SKU es obligatorio.";
        } elseif (!preg_match('/^[A-Za-z0-9\-]{1,30}$/', $p["productSku"])) {
            $this->errores["productSku"] = "Use solo letras, números y guiones (máximo 30).";
        } elseif (DaoProductos::existeValor("productSku", $p["productSku"], $this->productId)) {
            $this->errores["productSku"] = "Ya existe otro producto con este SKU.";
        }

        if ($p["productBarcode"] !== "") {
            if (!preg_match('/^[0-9]{6,30}$/', $p["productBarcode"])) {
                $this->errores["productBarcode"] = "Solo números, entre 6 y 30 dígitos.";
            } elseif (DaoProductos::existeValor("productBarcode", $p["productBarcode"], $this->productId)) {
                $this->errores["productBarcode"] = "Ya existe otro producto con este código de barras.";
            }
        }

        if ($p["productName"] === "") {
            $this->errores["productName"] = "El nombre es obligatorio.";
        } elseif (mb_strlen($p["productName"]) > 255) {
            $this->errores["productName"] = "El nombre no puede pasar de 255 caracteres.";
        }

        if (mb_strlen($p["productDescription"]) > 2000) {
            $this->errores["productDescription"] = "La descripción no puede pasar de 2000 caracteres.";
        }

        $categoriaValida = false;
        foreach (DaoProductos::getCategorias() as $cat) {
            if (intval($cat["categoriaId"]) === $p["categoriaId"]) {
                $categoriaValida = true;
            }
        }
        if (!$categoriaValida) {
            $this->errores["categoriaId"] = "Seleccione una categoría.";
        }

        $esPrecio = '/^\d{1,8}(\.\d{1,2})?$/';
        if (!preg_match($esPrecio, $p["productCost"])) {
            $this->errores["productCost"] = "Costo no válido. Ejemplo: 25.50";
        }
        if (!preg_match($esPrecio, $p["productPrice"]) || floatval($p["productPrice"]) <= 0) {
            $this->errores["productPrice"] = "Precio no válido, debe ser mayor que 0. Ejemplo: 35.00";
        } elseif (!isset($this->errores["productCost"]) && floatval($p["productPrice"]) < floatval($p["productCost"])) {
            $this->errores["productPrice"] = "El precio de venta no puede ser menor que el costo.";
        }

        if (!preg_match('/^\d{1,6}$/', strval($p["productStock"]))) {
            $this->errores["productStock"] = "La cantidad debe ser un número entero de 0 en adelante.";
        }

        if (!in_array($p["productStatus"], array("ACT", "INA"), true)) {
            $this->errores["productStatus"] = "Seleccione un estado.";
        }
    }

    /**
     * imagen subida la valida y la guarda como {SKU}.jpg / .png / .webp
     */
    private function _guardarImagen()
    {
        if (!isset($_FILES["productImg"]) || $_FILES["productImg"]["error"] === UPLOAD_ERR_NO_FILE) {
            return; // No se cambió la imagen
        }
        $archivo = $_FILES["productImg"];
        if ($archivo["error"] !== UPLOAD_ERR_OK) {
            $this->errores["productImg"] = "No se pudo subir la imagen (máximo 2 MB).";
            return;
        }
        if ($archivo["size"] > self::MAX_IMG) {
            $this->errores["productImg"] = "La imagen no puede pasar de 2 MB.";
            return;
        }
        // Se revisa el contenido real del archivo, no solo su nombre
        $info = @getimagesize($archivo["tmp_name"]);
        $extensiones = array(IMAGETYPE_JPEG => "jpg", IMAGETYPE_PNG => "png", IMAGETYPE_WEBP => "webp");
        if ($info === false || !isset($extensiones[$info[2]])) {
            $this->errores["productImg"] = "La imagen debe ser JPG, PNG o WEBP.";
            return;
        }
        $ruta = self::CARPETA_IMG . $this->producto["productSku"] . "." . $extensiones[$info[2]];
        if (!move_uploaded_file($archivo["tmp_name"], $ruta)) {
            $this->errores["productImg"] = "No se pudo guardar la imagen en el servidor.";
            return;
        }
        $this->producto["productImgUrl"] = $ruta;
    }

    /**
     * El token evita que otro sitio envíe este formulario a nombre del admin
     */
    private function _validarToken()
    {
        $enviado = isset($_POST["xssToken"]) ? $_POST["xssToken"] : "";
        $guardado = isset($_SESSION["mntProductoToken"]) ? $_SESSION["mntProductoToken"] : "";
        if ($guardado === "" || !hash_equals($guardado, $enviado)) {
            $this->_volverALista("La sesión del formulario expiró. Intente de nuevo.");
        }
    }

    private function _volverALista($mensaje)
    {
        $_SESSION["mntMsg"] = $mensaje;
        \Utilities\Site::redirectTo("index.php?page=Mnt_Productos");
    }

    private function _mostrarVista()
    {
        $token = bin2hex(random_bytes(16));
        $_SESSION["mntProductoToken"] = $token;

        $soloLectura = in_array($this->mode, array("DSP", "DEL"), true);

        $viewData = array();
        foreach ($this->producto as $campo => $valor) {
            $viewData[$campo] = htmlspecialchars(strval($valor));
        }

        $categorias = array();
        foreach (DaoProductos::getCategorias() as $cat) {
            $categorias[] = array(
                "categoriaId" => $cat["categoriaId"],
                "categoriaNombre" => htmlspecialchars($cat["categoriaNombre"])
                    . ($cat["categoriaEst"] === "ACT" ? "" : " (inactiva)"),
                "selected" => intval($cat["categoriaId"]) === intval($this->producto["categoriaId"]) ? "selected" : ""
            );
        }

        //Un mensaje de error por campo
        foreach (array("productSku", "productBarcode", "productName", "productDescription", "categoriaId",
            "productCost", "productPrice", "productStock", "productStatus", "productImg") as $campo) {
            $viewData["error" . ucfirst($campo)] = isset($this->errores[$campo]) ? $this->errores[$campo] : "";
        }

        $viewData["mode"] = $this->mode;
        $viewData["modeDsc"] = $this->modos[$this->mode];
        $viewData["productId"] = $this->productId;
        $viewData["xssToken"] = $token;
        $viewData["categorias"] = $categorias;
        $viewData["readonly"] = $soloLectura ? "readonly" : "";
        $viewData["disabled"] = $soloLectura ? "disabled" : "";
        $viewData["esEditable"] = !$soloLectura;
        $viewData["esDSP"] = $this->mode === "DSP";
        $viewData["esDEL"] = $this->mode === "DEL";
        $viewData["hayErrores"] = count($this->errores) > 0;
        $viewData["tieneImagen"] = $this->producto["productImgUrl"] !== "";
        $viewData["imagenVista"] = $this->producto["productImgUrl"] !== ""
            ? htmlspecialchars($this->producto["productImgUrl"])
            : "public/imgs/productos/sin-imagen.svg";
        $viewData["selACT"] = $this->producto["productStatus"] === "ACT" ? "selected" : "";
        $viewData["selINA"] = $this->producto["productStatus"] === "INA" ? "selected" : "";
        $viewData["puedeEditar"] = $this->isFeatureAutorized("Mnt_Productos_Update");

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/producto", $viewData);
    }
}