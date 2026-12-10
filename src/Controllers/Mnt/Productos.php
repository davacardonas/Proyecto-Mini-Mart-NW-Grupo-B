<?php
namespace Controllers\Mnt;

use Controllers\PrivateController;
use Dao\Mnt\Productos as DaoProductos;

class Productos extends PrivateController
{
    /** Productos por página */
    private $porPagina = 10;

    public function run() :void
    {
        // ---------- Filtros recibidos por GET ----------
        $buscar = isset($_GET["buscar"]) ? trim(strip_tags($_GET["buscar"])) : "";
        $buscar = mb_substr($buscar, 0, 60);
        $categoria = isset($_GET["categoria"]) ? intval($_GET["categoria"]) : 0;
        $estado = isset($_GET["estado"]) ? strtoupper(trim($_GET["estado"])) : "";
        if (!in_array($estado, array("ACT", "INA"), true)) {
            $estado = "";
        }
        $pagina = isset($_GET["pagina"]) ? max(1, intval($_GET["pagina"])) : 1;

        // ---------- Paginación ----------
        $total = DaoProductos::contarProductos($buscar, $categoria, $estado);
        $totalPaginas = max(1, intval(ceil($total / $this->porPagina)));
        $pagina = min($pagina, $totalPaginas);
        $inicio = ($pagina - 1) * $this->porPagina;

        $productos = DaoProductos::getProductos($buscar, $categoria, $estado, $inicio, $this->porPagina);

        // Los filtros se repiten en cada enlace de página
        $filtrosUrl = "&buscar=" . rawurlencode($buscar)
            . "&categoria=" . $categoria
            . "&estado=" . $estado;

        $paginas = array();
        for ($i = 1; $i <= $totalPaginas; $i++) {
            $paginas[] = array(
                "numero" => $i,
                "claseActual" => $i === $pagina ? "actual" : ""
            );
        }

        // Combo de categorías con la seleccionada marcada
        $categorias = array();
        foreach (DaoProductos::getCategorias() as $cat) {
            $categorias[] = array(
                "categoriaId" => $cat["categoriaId"],
                "categoriaNombre" => htmlspecialchars($cat["categoriaNombre"]),
                "selected" => intval($cat["categoriaId"]) === $categoria ? "selected" : ""
            );
        }

        // Mensaje que dejó el formulario después de guardar
        $mensaje = "";
        if (isset($_SESSION["mntMsg"])) {
            $mensaje = $_SESSION["mntMsg"];
            unset($_SESSION["mntMsg"]);
        }

        $viewData = array(
            "productos"     => $productos,
            "hayProductos"  => count($productos) > 0,
            "total"         => $total,
            "pagina"        => $pagina,
            "totalPaginas"  => $totalPaginas,
            "paginas"       => $paginas,
            "hayPaginas"    => $totalPaginas > 1,
            "hayAnterior"   => $pagina > 1,
            "haySiguiente"  => $pagina < $totalPaginas,
            "paginaAnterior" => $pagina - 1,
            "paginaSiguiente" => $pagina + 1,
            "filtrosUrl"    => $filtrosUrl,

            "buscar"        => htmlspecialchars($buscar),
            "categorias"    => $categorias,
            "selEstTodos"   => $estado === "" ? "selected" : "",
            "selEstACT"     => $estado === "ACT" ? "selected" : "",
            "selEstINA"     => $estado === "INA" ? "selected" : "",
            "mensaje"       => htmlspecialchars($mensaje),
            "hayMensaje"    => $mensaje !== "",
            "puedeCrear"    => $this->isFeatureAutorized("Mnt_Productos_New"),
            "puedeEditar"   => $this->isFeatureAutorized("Mnt_Productos_Update"),
            "puedeDesactivar" => $this->isFeatureAutorized("Mnt_Productos_Delete")
        );

        \Utilities\Site::addLink("public/css/admin.css");
        \Views\Renderer::render("mnt/productos", $viewData);
    }
}