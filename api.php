<?php
// Cabeceras para permitir peticiones JSON y CORS
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

// Responder rápido si es una petición de verificación previa (CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

require_once 'conexion.php';

$metodo = $_SERVER['REQUEST_METHOD'];
// Leer el cuerpo JSON enviado en la petición (para POST, PUT, DELETE)
$datos = json_decode(file_get_contents("php://input"), true);

switch ($metodo) {
    // 1. CONSULTAR (Todos o uno por ID)
    case 'GET':
        if (isset($_GET['id'])) {
            $stmt = $pdo->prepare("SELECT * FROM productos WHERE id = ?");
            $stmt->execute([$_GET['id']]);
            $producto = $stmt->fetch();
            
            if ($producto) {
                echo json_encode($producto);
            } else {
                http_response_code(404);
                echo json_encode(["mensaje" => "Producto no encontrado"]);
            }
        } else {
            $stmt = $pdo->query("SELECT * FROM productos");
            echo json_encode($stmt->fetchAll());
        }
        break;

    // 2. CREAR (Opcional, por si necesitas agregar nuevos)
    case 'POST':
        if (!empty($datos['nombre']) && isset($datos['precio']) && !empty($datos['caracteristicas']) && !empty($datos['imagen_url'])) {
            $sql = "INSERT INTO productos (nombre, precio, caracteristicas, imagen_url) VALUES (?, ?, ?, ?)";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([
                $datos['nombre'],
                $datos['precio'],
                $datos['caracteristicas'],
                $datos['imagen_url']
            ]);
            http_response_code(201);
            echo json_encode(["mensaje" => "Producto creado", "id" => $pdo->lastInsertId()]);
        } else {
            http_response_code(400);
            echo json_encode(["error" => "Faltan datos obligatorios"]);
        }
        break;

    // 3. ACTUALIZAR
    case 'PUT':
        // Permite pasar el ID por URL (api.php?id=1) o dentro del JSON
        $id = $_GET['id'] ?? $datos['id'] ?? null;

        if ($id && !empty($datos['nombre']) && isset($datos['precio']) && !empty($datos['caracteristicas']) && !empty($datos['imagen_url'])) {
            $sql = "UPDATE productos SET nombre = ?, precio = ?, caracteristicas = ?, imagen_url = ? WHERE id = ?";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([
                $datos['nombre'],
                $datos['precio'],
                $datos['caracteristicas'],
                $datos['imagen_url'],
                $id
            ]);

            if ($stmt->rowCount() > 0) {
                echo json_encode(["mensaje" => "Producto actualizado correctamente"]);
            } else {
                echo json_encode(["mensaje" => "No se realizaron cambios o el ID no existe"]);
            }
        } else {
            http_response_code(400);
            echo json_encode(["error" => "Falta el ID o datos para actualizar"]);
        }
        break;

    // 4. ELIMINAR
    case 'DELETE':
        $id = $_GET['id'] ?? $datos['id'] ?? null;

        if ($id) {
            $stmt = $pdo->prepare("DELETE FROM productos WHERE id = ?");
            $stmt->execute([$id]);

            if ($stmt->rowCount() > 0) {
                echo json_encode(["mensaje" => "Producto eliminado correctamente"]);
            } else {
                http_response_code(404);
                echo json_encode(["error" => "Producto no encontrado"]);
            }
        } else {
            http_response_code(400);
            echo json_encode(["error" => "Se requiere el ID para eliminar"]);
        }
        break;

    default:
        http_response_code(405);
        echo json_encode(["error" => "Método no permitido"]);
        break;
}
?>