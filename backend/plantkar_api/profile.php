<?php
require 'config.php';
$user = authUser($pdo);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  $d = input();
  $pdo->prepare('UPDATE users SET full_name=?, phone=?, user_type=?, location=? WHERE id=?')->execute([
    trim($d['full_name'] ?? $user['full_name']), trim($d['phone'] ?? ''),
    trim($d['user_type'] ?? 'Local Farmer'), trim($d['location'] ?? ''), $user['id']
  ]);
  $st = $pdo->prepare('SELECT id, full_name, email, phone, user_type, location FROM users WHERE id=?');
  $st->execute([$user['id']]); $user = $st->fetch();
}
respond(true, ['user' => $user]);
