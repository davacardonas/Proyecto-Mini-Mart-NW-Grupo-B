<?php
namespace Controllers\Sec;

use Dao\Security\Bitacora;

class Login extends \Controllers\PublicController
{
    private $txtEmail = "";
    private $txtPswd = "";
    private $errorEmail = "";
    private $errorPswd = "";
    private $generalError = "";
    private $hasError = false;

    private function _redirtoSeguro($redirto)
    {
        $patron = '/^(\/[A-Za-z0-9_\-]+)*\/?index\.php\?page=[A-Za-z0-9_.\-]+(&[A-Za-z0-9_\-]+=[A-Za-z0-9_\-%.]*)*$/';
        return preg_match($patron, $redirto) ? $redirto : "";
    }

    public function run() :void
    {
        // Página a la que se regresa después del login (ya validada)
        $redirto = $this->_redirtoSeguro(
            strval(\Utilities\Context::getContextByKey("redirto"))
        );
        // Para la vista se envía codificada, así no se rompe el formulario
        \Utilities\Context::setContext("redirto", $redirto !== "" ? rawurlencode($redirto) : "");

        if ($this->isPostBack()) {
            $this->txtEmail = isset($_POST["txtEmail"]) ? trim($_POST["txtEmail"]) : "";
            $this->txtPswd = isset($_POST["txtPswd"]) ? $_POST["txtPswd"] : "";

            if (!\Utilities\Validators::IsValidEmail($this->txtEmail)) {
                $this->errorEmail = "¡Correo no tiene el formato adecuado!";
                $this->hasError = true;
            }
            if (\Utilities\Validators::IsEmpty($this->txtPswd)) {
                $this->errorPswd = "¡Debe ingresar una contraseña!";
                $this->hasError = true;
            }
            if (! $this->hasError) {
                if ($dbUser = \Dao\Security\Security::getUsuarioByEmail($this->txtEmail)) {
                    if ($dbUser["userest"] != \Dao\Security\Estados::ACTIVO) {
                        $this->generalError = "¡Credenciales son incorrectas!";
                        $this->hasError = true;
                        Bitacora::registrarIntentoFallido(
                            $this->txtEmail,
                            "Cuenta con estado " . $dbUser["userest"],
                            $dbUser["usercod"]
                        );
                    } elseif (!\Dao\Security\Security::verifyPassword($this->txtPswd, $dbUser["userpswd"])) {
                        $this->generalError = "¡Credenciales son incorrectas!";
                        $this->hasError = true;
                        Bitacora::registrarIntentoFallido(
                            $this->txtEmail,
                            "Contraseña incorrecta",
                            $dbUser["usercod"]
                        );
                    }
                    if (! $this->hasError) {
                        \Utilities\Security::login(
                            $dbUser["usercod"],
                            $dbUser["username"],
                            $dbUser["useremail"]
                        );
                        Bitacora::registrarInicioSesion(
                            $dbUser["usercod"],
                            $dbUser["useremail"]
                        );
                        \Utilities\Site::redirectTo($redirto !== "" ? $redirto : "index.php");
                    }
                } else {
                    // Mismo mensaje que con contraseña incorrecta: no se revela si el correo existe
                    $this->generalError = "¡Credenciales son incorrectas!";
                    $this->hasError = true;
                    Bitacora::registrarIntentoFallido($this->txtEmail, "Correo no registrado", null);
                }
            }
        }
        // La contraseña nunca se devuelve a la vista
        $this->txtPswd = "";
        $dataView = get_object_vars($this);
        \Views\Renderer::render("security/login", $dataView);
    }
}
?>