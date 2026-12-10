<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Ofertas as DaoOfertas;

class Oferta extends PrivateController
{
    /** Formato de los campos de fecha y hora del navegador (datetime-local) */
    const FORMATO_INPUT = "Y-m-d\TH:i";

    private $modos = array(
        "INS" => "Nueva oferta",
        "UPD" => "Editar oferta",
        "DSP" => "Detalle de la oferta",
        "DEL" => "Desactivar oferta"
    );

    private $mode = "DSP";
    private $ofertaId = 0;
    private $oferta = array(
        "productId" => 0,
        "ofertaPrecio" => "",
        "ofertaInicio" => "",
        "ofertaFin" => "",
        "ofertaEst" => "ACT",
        "inicioDb" => "",
        "finDb" => ""
    );
    private $precioNormal = "";
    private $errores = array();

    public function run() :void
    {
        $this->_leerModo();

        if ($this->isPostBack()) {
            $this->_validarToken();
            if ($this->mode === "DEL") {
                DaoOfertas::desactivar($this->ofertaId);
                $this->_volverALista("Oferta desactivada correctamente.");
            }
            $this->_leerFormulario();
            $this->_validar();
            if (count($this->errores) === 0) {
                if ($this->mode === "INS") {
                    DaoOfertas::insertar($this->oferta);
                    $this->_volverALista("Oferta creada correctamente.");
                } else {
                    DaoOfertas::actualizar($this->ofertaId, $this->oferta);
                    $this->_volverALista("Oferta actualizada correctamente.");
                }
            }
        }

        $this->_mostrarVista();
    }

    private function _leerModo()
    {
        $mode = isset($_GET["mode"]) ? strtoupper($_GET["mode"]) : "DSP";
        if (!isset($this->modos[$mode])) {
            $this->_volverALista("Modo de formulario no válido.");
        }
        $this->mode = $mode;

        if ($mode === "INS") {
            // Por defecto: desde ahora y por 7 días
            $this->oferta["ofertaInicio"] = date(self::FORMATO_INPUT);
            $this->oferta["ofertaFin"] = date(self::FORMATO_INPUT, strtotime("+7 days"));
        } else {
            $this->ofertaId = isset($_GET["id"]) ? intval($_GET["id"]) : 0;
            $registro = DaoOfertas::getOfertaById($this->ofertaId);
            if (!$registro) {
                $this->_volverALista("La oferta no existe.");
            }
            $this->oferta["productId"] = intval($registro["productId"]);
            $this->oferta["ofertaPrecio"] = $registro["ofertaPrecio"];
            $this->oferta["ofertaInicio"] = $registro["inicioInput"];
            $this->oferta["ofertaFin"] = $registro["finInput"];
            $this->oferta["ofertaEst"] = $registro["ofertaEst"];
            $this->precioNormal = number_format(floatval($registro["productPrice"]), 2);
        }
    }

    private function _leerFormulario()
    {
        $texto = function ($campo) {
            return isset($_POST[$campo]) ? trim(strip_tags($_POST[$campo])) : "";
        };
        $this->oferta["productId"] = intval($texto("productId"));
        $this->oferta["ofertaPrecio"] = str_replace(",", "", $texto("ofertaPrecio"));
        $this->oferta["ofertaInicio"] = $texto("ofertaInicio");
        $this->oferta["ofertaFin"] = $texto("ofertaFin");
        $this->oferta["ofertaEst"] = $texto("ofertaEst");
    }

    private function _validar()
    {
        $o = &$this->oferta;

        $producto = DaoOfertas::getProducto($o["productId"]);
        if (!$producto) {
            $this->errores["productId"] = "Seleccione un producto activo.";
        }

        if (!preg_match('/^\d{1,8}(\.\d{1,2})?$/', $o["ofertaPrecio"]) || floatval($o["ofertaPrecio"]) <= 0) {
            $this->errores["ofertaPrecio"] = "Precio no válido, debe ser mayor que 0. Ejemplo: 29.99";
        } elseif ($producto && floatval($o["ofertaPrecio"]) >= floatval($producto["productPrice"])) {
            $this->errores["ofertaPrecio"] = "El precio de oferta debe ser menor que el precio normal (L "
                . number_format(floatval($producto["productPrice"]), 2) . ").";
        }

        $inicio = \DateTime::createFromFormat(self::FORMATO_INPUT, $o["ofertaInicio"]);
        $fin = \DateTime::createFromFormat(self::FORMATO_INPUT, $o["ofertaFin"]);
        if (!$inicio) {
            $this->errores["ofertaInicio"] = "Indique la fecha y hora de inicio.";
        }
        if (!$fin) {
            $this->errores["ofertaFin"] = "Indique la fecha y hora de fin.";
        }
        if ($inicio && $fin) {
            if ($fin <= $inicio) {
                $this->errores["ofertaFin"] = "La fecha de fin debe ser posterior a la de inicio.";
            } elseif ($this->mode === "INS" && $fin <= new \DateTime()) {
                $this->errores["ofertaFin"] = "La oferta no puede terminar en el pasado.";
            }
            $o["inicioDb"] = $inicio->format("Y-m-d H:i:00");
            $o["finDb"] = $fin->format("Y-m-d H:i:00");
        }

        if (!in_array($o["ofertaEst"], array("ACT", "INA"), true)) {
            $this->errores["ofertaEst"] = "Seleccione un estado.";
        }

    //producto no puede tener dos ofertas activas al mismo tiempo
        if (count($this->errores) === 0 && $o["ofertaEst"] === "ACT") {
            $cruzada = DaoOfertas::getOfertaCruzada(
                $o["productId"],
                $o["inicioDb"],
                $o["finDb"],
                $this->ofertaId
            );
            if ($cruzada) {
                $this->errores["ofertaInicio"] = "Este producto ya tiene una oferta activa del "
                    . $cruzada["inicio"] . " al " . $cruzada["fin"] . ".";
            }
        }
    }

    private function _validarToken()
    {
        $enviado = isset($_POST["xssToken"]) ? $_POST["xssToken"] : "";
        $guardado = isset($_SESSION["mntOfertaToken"]) ? $_SESSION["mntOfertaToken"] : "";
        if ($guardado === "" || !hash_equals($guardado, $enviado)) {
            $this->_volverALista("La sesión del formulario expiró. Intente de nuevo.");
        }
    }

    private function _volverALista($mensaje)
    {
        $_SESSION["mntMsg"] = $mensaje;
        \Utilities\Site::redirectTo("index.php?page=Mnt_Ofertas");
    }

    private function _mostrarVista()
    {
        $token = bin2hex(random_bytes(16));
        $_SESSION["mntOfertaToken"] = $token;

        $soloLectura = in_array($this->mode, array("DSP", "DEL"), true);

        $productos = array();
        foreach (DaoOfertas::getProductos() as $p) {
            $productos[] = array(
                "productId" => $p["productId"],
                "texto" => htmlspecialchars($p["productName"]) . " (SKU " . htmlspecialchars($p["productSku"])
                    . ") - L " . number_format(floatval($p["productPrice"]), 2),
                "selected" => intval($p["productId"]) === $this->oferta["productId"] ? "selected" : ""
            );
        }

        $campos = array("productId", "ofertaPrecio", "ofertaInicio", "ofertaFin", "ofertaEst");
        $viewData = array();
        foreach ($campos as $campo) {
            $viewData[$campo] = htmlspecialchars(strval($this->oferta[$campo]));
            $viewData["error" . ucfirst($campo)] = isset($this->errores[$campo]) ? $this->errores[$campo] : "";
        }

        $viewData["mode"] = $this->mode;
        $viewData["modeDsc"] = $this->modos[$this->mode];
        $viewData["ofertaId"] = $this->ofertaId;
        $viewData["productos"] = $productos;
        $viewData["precioNormal"] = $this->precioNormal;
        $viewData["hayPrecioNormal"] = $this->precioNormal !== "";
        $viewData["xssToken"] = $token;
        $viewData["readonly"] = $soloLectura ? "readonly" : "";
        $viewData["disabled"] = $soloLectura ? "disabled" : "";
        $viewData["esEditable"] = !$soloLectura;
        $viewData["esDSP"] = $this->mode === "DSP";
        $viewData["esDEL"] = $this->mode === "DEL";
        $viewData["hayErrores"] = count($this->errores) > 0;
        $viewData["selACT"] = $this->oferta["ofertaEst"] === "ACT" ? "selected" : "";
        $viewData["selINA"] = $this->oferta["ofertaEst"] === "INA" ? "selected" : "";

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/oferta", $viewData);
    }
}