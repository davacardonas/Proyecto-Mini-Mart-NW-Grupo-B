<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Categorias as DaoCategorias;


class Categoria extends PrivateController
{
    private $modos = array(
        "INS" => "Nueva categoría",
        "UPD" => "Editar categoría",
        "DSP" => "Detalle de la categoría",
        "DEL" => "Desactivar categoría"
    );

    private $mode = "DSP";
    private $categoriaId = 0;
    private $categoria = array(
        "categoriaNombre" => "",
        "categoriaSlug" => "",
        "categoriaEst" => "ACT"
    );
    private $productosActivos = 0;
    private $errores = array();

    public function run() :void
    {
        $this->_leerModo();

        if ($this->isPostBack()) {
            $this->_validarToken();
            if ($this->mode === "DEL") {
                DaoCategorias::desactivar($this->categoriaId);
                $this->_volverALista("Categoría desactivada correctamente.");
            }

            $this->categoria["categoriaNombre"] = isset($_POST["categoriaNombre"])
                ? trim(strip_tags($_POST["categoriaNombre"])) : "";
            $this->categoria["categoriaEst"] = isset($_POST["categoriaEst"])
                ? trim($_POST["categoriaEst"]) : "";
            // El slug solo se genera al crear; después no cambia
            if ($this->mode === "INS") {
                $this->categoria["categoriaSlug"] = self::crearSlug($this->categoria["categoriaNombre"]);
            }

            $this->_validar();

            if (count($this->errores) === 0) {
                if ($this->mode === "INS") {
                    DaoCategorias::insertar(
                        $this->categoria["categoriaNombre"],
                        $this->categoria["categoriaSlug"],
                        $this->categoria["categoriaEst"]
                    );
                    $this->_volverALista("Categoría creada correctamente.");
                } else {
                    DaoCategorias::actualizar(
                        $this->categoriaId,
                        $this->categoria["categoriaNombre"],
                        $this->categoria["categoriaEst"]
                    );
                    $this->_volverALista("Categoría actualizada correctamente.");
                }
            }
        }

        $this->_mostrarVista();
    }

    /**
     * Convierte un nombre en slug para la URL: "Bebidas Frías" -> "bebidas-frias"
     */
    public static function crearSlug($texto)
    {
        $texto = mb_strtolower(trim($texto), "UTF-8");
        $texto = strtr($texto, array(
            "á" => "a", "é" => "e", "í" => "i", "ó" => "o", "ú" => "u", "ü" => "u", "ñ" => "n"
        ));
        $texto = preg_replace('/[^a-z0-9]+/', '-', $texto);
        return trim($texto, "-");
    }

    private function _leerModo()
    {
        $mode = isset($_GET["mode"]) ? strtoupper($_GET["mode"]) : "DSP";
        if (!isset($this->modos[$mode])) {
            $this->_volverALista("Modo de formulario no válido.");
        }
        $this->mode = $mode;

        if ($mode !== "INS") {
            $this->categoriaId = isset($_GET["id"]) ? intval($_GET["id"]) : 0;
            $registro = DaoCategorias::getCategoriaById($this->categoriaId);
            if (!$registro) {
                $this->_volverALista("La categoría no existe.");
            }
            $this->categoria["categoriaNombre"] = $registro["categoriaNombre"];
            $this->categoria["categoriaSlug"] = $registro["categoriaSlug"];
            $this->categoria["categoriaEst"] = $registro["categoriaEst"];
            $this->productosActivos = intval($registro["productosActivos"]);
        }
    }

    private function _validar()
    {
        $c = $this->categoria;

        if ($c["categoriaNombre"] === "") {
            $this->errores["categoriaNombre"] = "El nombre es obligatorio.";
        } elseif (mb_strlen($c["categoriaNombre"]) > 100) {
            $this->errores["categoriaNombre"] = "El nombre no puede pasar de 100 caracteres.";
        } elseif ($this->mode === "INS" && $c["categoriaSlug"] === "") {
            $this->errores["categoriaNombre"] = "El nombre debe tener al menos una letra o número.";
        } elseif (DaoCategorias::existeValor("categoriaNombre", $c["categoriaNombre"], $this->categoriaId)) {
            $this->errores["categoriaNombre"] = "Ya existe una categoría con este nombre.";
        } elseif ($this->mode === "INS" && DaoCategorias::existeValor("categoriaSlug", $c["categoriaSlug"], 0)) {
            $this->errores["categoriaNombre"] = "Ya existe una categoría con un nombre equivalente.";
        }

        if (!in_array($c["categoriaEst"], array("ACT", "INA"), true)) {
            $this->errores["categoriaEst"] = "Seleccione un estado.";
        }
    }

    private function _validarToken()
    {
        $enviado = isset($_POST["xssToken"]) ? $_POST["xssToken"] : "";
        $guardado = isset($_SESSION["mntCategoriaToken"]) ? $_SESSION["mntCategoriaToken"] : "";
        if ($guardado === "" || !hash_equals($guardado, $enviado)) {
            $this->_volverALista("La sesión del formulario expiró. Intente de nuevo.");
        }
    }

    private function _volverALista($mensaje)
    {
        $_SESSION["mntMsg"] = $mensaje;
        \Utilities\Site::redirectTo("index.php?page=Mnt_Categorias");
    }

    private function _mostrarVista()
    {
        $token = bin2hex(random_bytes(16));
        $_SESSION["mntCategoriaToken"] = $token;

        $soloLectura = in_array($this->mode, array("DSP", "DEL"), true);

        $viewData = array(
            "mode"              => $this->mode,
            "modeDsc"           => $this->modos[$this->mode],
            "categoriaId"       => $this->categoriaId,
            "categoriaNombre"   => htmlspecialchars($this->categoria["categoriaNombre"]),
            "categoriaSlug"     => htmlspecialchars($this->categoria["categoriaSlug"]),
            "productosActivos"  => $this->productosActivos,
            "xssToken"          => $token,
            "readonly"          => $soloLectura ? "readonly" : "",
            "disabled"          => $soloLectura ? "disabled" : "",
            "esINS"             => $this->mode === "INS",
            "esEditable"        => !$soloLectura,
            "esDSP"             => $this->mode === "DSP",
            "esDEL"             => $this->mode === "DEL",
            "hayErrores"        => count($this->errores) > 0,
            "errorCategoriaNombre" => isset($this->errores["categoriaNombre"]) ? $this->errores["categoriaNombre"] : "",
            "errorCategoriaEst" => isset($this->errores["categoriaEst"]) ? $this->errores["categoriaEst"] : "",
            "selACT"            => $this->categoria["categoriaEst"] === "ACT" ? "selected" : "",
            "selINA"            => $this->categoria["categoriaEst"] === "INA" ? "selected" : ""
        );

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/categoria", $viewData);
    }
}