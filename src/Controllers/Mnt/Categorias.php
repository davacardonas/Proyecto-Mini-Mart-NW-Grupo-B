<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Categorias as DaoCategorias;


class Categorias extends PrivateController
{
    public function run() :void
    {
        $estado = isset($_GET["estado"]) ? strtoupper(trim($_GET["estado"])) : "";
        if (!in_array($estado, array("ACT", "INA"), true)) {
            $estado = "";
        }

        $categorias = array();
        foreach (DaoCategorias::getCategorias($estado) as $cat) {
            $cat["categoriaNombre"] = htmlspecialchars($cat["categoriaNombre"]);
            $categorias[] = $cat;
        }

        $mensaje = "";
        if (isset($_SESSION["mntMsg"])) {
            $mensaje = $_SESSION["mntMsg"];
            unset($_SESSION["mntMsg"]);
        }

        $viewData = array(
            "categorias"    => $categorias,
            "hayCategorias" => count($categorias) > 0,
            "total"         => count($categorias),
            "selEstTodos"   => $estado === "" ? "selected" : "",
            "selEstACT"     => $estado === "ACT" ? "selected" : "",
            "selEstINA"     => $estado === "INA" ? "selected" : "",
            "mensaje"       => htmlspecialchars($mensaje),
            "hayMensaje"    => $mensaje !== ""
        );

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/categorias", $viewData);
    }
}