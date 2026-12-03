<?php
require 'config.php';
$d = input();
$name = trim($d['full_name'] ?? ''); $email = strtolower(trim($d['email'] ?? ''));
$pass = $d['password'] ?? ''; $phone = trim($d['phone'] ?? '');
$type = trim($d['user_type'] ?? 'Local Farmer'); $loc = trim($d['location'] ?? '');

if (!$name || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($pass) < 6)
  respond(false, ['message' => 'Enter name, valid email and password (min 6 chars)'], 400);

$st = $pdo->prepare('SELECT id FROM users WHERE email = ?'); $st->execute([$email]);
if ($st->fetch()) respond(false, ['message' => 'Email already registered'], 409);

$token = bin2hex(random_bytes(32));
$pdo->prepare('INSERT INTO users (full_name,email,phone,password,user_type,location,api_token) VALUES (?,?,?,?,?,?,?)')
    ->execute([$name, $email, $phone, password_hash($pass, PASSWORD_DEFAULT), $type, $loc, $token]);

respond(true, ['message' => 'Registered', 'token' => $token]);
