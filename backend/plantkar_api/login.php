<?php
require 'config.php';
$d = input();
$email = strtolower(trim($d['email'] ?? '')); $pass = $d['password'] ?? '';

$st = $pdo->prepare('SELECT * FROM users WHERE email = ?'); $st->execute([$email]);
$u = $st->fetch();
if (!$u || !password_verify($pass, $u['password']))
  respond(false, ['message' => 'Wrong email or password'], 401);

$token = bin2hex(random_bytes(32));
$pdo->prepare('UPDATE users SET api_token = ? WHERE id = ?')->execute([$token, $u['id']]);
respond(true, ['token' => $token]);
