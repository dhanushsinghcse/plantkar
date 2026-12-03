<?php
require 'config.php';
$user = authUser($pdo);
$d = input();
$soil = $d['soil'] ?? ''; $month = $d['month'] ?? ''; $weather = $d['weather'] ?? ''; $water = $d['water'] ?? '';

$pdo->prepare('INSERT INTO search_history (user_id,soil,month,weather,water) VALUES (?,?,?,?,?)')
    ->execute([$user['id'], $soil, $month, $weather, $water]);

function has($list, $v) { $a = array_map('trim', explode(',', $list)); return in_array($v, $a) || in_array('All', $a); }

$results = [];
foreach ($pdo->query('SELECT * FROM crops') as $c) {
  $score = 0; $why = [];
  if (has($c['soils'], $soil))      { $score += 40; $why[] = 'Suits your soil'; }
  if (has($c['months'], $month))    { $score += 25; $why[] = 'Right season'; }
  if (has($c['weathers'], $weather)){ $score += 20; $why[] = 'Fits the weather'; }
  if (has($c['water'], $water))     { $score += 15; $why[] = 'Matches your water supply'; }
  $c['score'] = $score; $c['why'] = $why;
  $results[] = $c;
}
usort($results, fn($a, $b) => $b['score'] <=> $a['score']);
$good = array_values(array_filter($results, fn($r) => $r['score'] >= 60));
respond(true, ['crops' => array_slice($good ?: $results, 0, $good ? 8 : 3), 'exact' => count($good) > 0]);
