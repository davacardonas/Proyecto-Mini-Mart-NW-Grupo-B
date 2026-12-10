<?php

namespace Controllers\Sec;

use Controllers\PublicController;
use \Utilities\Validators;
use Exception;

class Register extends PublicController
{
    private $txtNombre = "";
    private $txtEmail = "";
    private $txtPswd = "";
    private $errorNombre = "";
    private $errorEmail ="";
    private $errorPswd = "";
    private $generalError = "";
    private $hasErrors = false;
    public function run() :void
    {

        if ($this->isPostBack()) {
            $this->txtNombre = trim($_POST["txtNombre"] ?? "");
            $this->txtEmail = trim($_POST["txtEmail"] ?? "");
            $this->txtPswd = $_POST["txtPswd"] ?? "";
            //validaciones
            if (Validators::IsEmpty($this->txtNombre)) {
                $this->errorNombre = "Debe ingresar su nombre";
                $this->hasErrors = true;
            } elseif (!preg_match("/^[\p{L}][\p{L}\p{M} .'-]{0,79}$/u", $this->txtNombre)) {
                $this->errorNombre = "Ingrese un nombre válido de hasta 80 caracteres";
                $this->txtNombre = "";
                $this->hasErrors = true;
            }
            if (!(Validators::IsValidEmail($this->txtEmail)) || strlen($this->txtEmail) > 80) {
                $this->errorEmail = "El correo no tiene el formato adecuado";
                $this->txtEmail = "";
                $this->hasErrors = true;
            }
            if (!Validators::IsValidPassword($this->txtPswd)) {
                $this->errorPswd = "La contraseña debe tener al menos 8 caracteres una mayúscula, un número y un caracter especial.";
                $this->hasErrors = true;
            }

            if (!$this->hasErrors) {
                try{
                    if (\Dao\Security\Security::getUsuarioByEmail($this->txtEmail)) {
                        $this->errorEmail = "El correo ya está registrado";
                        $this->hasErrors = true;
                    } elseif (\Dao\Security\Security::newUsuario($this->txtEmail, $this->txtPswd, $this->txtNombre)) {
                        \Utilities\Site::redirectToWithMsg("index.php?page=Sec_Login", "¡Usuario Registrado Satisfactoriamente!");
                    } else {
                        $this->generalError = "No se pudo registrar el usuario";
                        $this->hasErrors = true;
                    }
                } catch (Exception $ex){
                    $this->generalError = "No se pudo registrar el usuario";
                    $this->hasErrors = true;
                }
            }
        }
        $viewData = get_object_vars($this);
        \Views\Renderer::render("security/sigin", $viewData);
    }
}
?>
