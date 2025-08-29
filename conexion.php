<?php
class Conexion extends PDO {
    private $host = 'localhost';
    private $db = 'equipocomputo';
    private $user = 'root';
    private $pass = 'root'; // o vacío si usas contraseña vacía

    public function __construct() {
        try {
            parent::__construct("mysql:host=$this->host;dbname=$this->db;charset=utf8", $this->user, $this->pass);
        } catch (Exception $e) {
            die("Error de conexión: " . $e->getMessage());
        }
    }
}
?>


