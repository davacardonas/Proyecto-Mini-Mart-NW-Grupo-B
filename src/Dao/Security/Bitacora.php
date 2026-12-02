<?php
namespace Dao\Security;

use Dao\Table;

class Bitacora extends Table
{
    public static function registrarInicioSesion($usercod, $useremail)
    {
        $sqlstr = "INSERT INTO bitacora (bitacorafch, bitprograma, bitdescripcion, bitobservacion, bitTipo, bitusuario)
            VALUES (NOW(), :bitprograma, :bitdescripcion, :bitobservacion, :bitTipo, :bitusuario);";
        $params = array(
            "bitprograma" => "Controllers\\Sec\\Login",
            "bitdescripcion" => "Inicio de sesion",
            "bitobservacion" => $useremail,
            "bitTipo" => "LOG",
            "bitusuario" => $usercod
        );
        return self::executeNonQuery($sqlstr, $params);
    }

    public static function getIniciosSesion()
    {
        $sqlstr = "SELECT b.bitacoracod, b.bitacorafch, u.username, u.useremail
            FROM bitacora b
            LEFT JOIN usuario u ON u.usercod = b.bitusuario
            WHERE b.bitTipo = 'LOG'
            ORDER BY b.bitacorafch DESC;";
        return self::obtenerRegistros($sqlstr, array());
    }
}
