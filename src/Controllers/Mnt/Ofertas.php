<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Ofertas as DaoOfertas;

class Ofertas extends PrivateController
{
    private $situaciones = array(
        "VIG" => "Vigente",
        "PRO" => "Programada",
        "VEN" => "Vencida",
        "INA" => "Inactiva"
    );

    public function run() :void
    {
        $situacion = isset($_GET["situacion"]) ? strtoupper(trim($_GET["situacion"])) : "";
        if (!isset($this->situaciones[$situacion])) {
            $situacion = "";
        }

        $ofertas = array();
        foreach (DaoOfertas::getOfertas($situacion) as $oferta) {
            $oferta["productName"] = htmlspecialchars($oferta["productName"]);
            $oferta["situacionTexto"] = $this->situaciones[$oferta["situacion"]];
            $oferta["situacionClase"] = strtolower($oferta["situacion"]);
            $oferta["activa"] = $oferta["ofertaEst"] === "ACT";
            $ofertas[] = $oferta;
        }

        $mensaje = "";
        if (isset($_SESSION["mntMsg"])) {
            $mensaje = $_SESSION["mntMsg"];
            unset($_SESSION["mntMsg"]);
        }

        $viewData = array(
            "ofertas"     => $ofertas,
            "hayOfertas"  => count($ofertas) > 0,
            "total"       => count($ofertas),
            "selTodas"    => $situacion === "" ? "selected" : "",
            "selVIG"      => $situacion === "VIG" ? "selected" : "",
            "selPRO"      => $situacion === "PRO" ? "selected" : "",
            "selVEN"      => $situacion === "VEN" ? "selected" : "",
            "selINA"      => $situacion === "INA" ? "selected" : "",
            "mensaje"     => htmlspecialchars($mensaje),
            "hayMensaje"  => $mensaje !== ""
        );

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/ofertas", $viewData);
    }
}