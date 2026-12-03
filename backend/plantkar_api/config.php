<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type, X-Auth-Token');
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') exit;

try {
  $pdo = new PDO('mysql:host=localhost;dbname=plantkar;charset=utf8mb4', 'root', '', [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
  ]);
} catch (Exception $e) {
  http_response_code(500);
  echo json_encode(['success' => false, 'message' => 'Database connection failed']);
  exit;
}

function input() { return json_decode(file_get_contents('php://input'), true) ?? []; }

function respond($ok, $data = [], $code = 200) {
  http_response_code($code);
  echo json_encode(array_merge(['success' => $ok], $data));
  exit;
}

function authUser($pdo) {
  $token = $_SERVER['HTTP_X_AUTH_TOKEN'] ?? '';
  if (!$token) respond(false, ['message' => 'Not logged in'], 401);
  $st = $pdo->prepare('SELECT id, full_name, email, phone, user_type, location FROM users WHERE api_token = ?');
  $st->execute([$token]);
  $u = $st->fetch();
  if (!$u) respond(false, ['message' => 'Session expired'], 401);
  return $u;
}
