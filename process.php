<?php
header('Content-Type: application/json; charset=UTF-8');

$command = isset($_POST['command']) ? trim($_POST['command']) : '';
$response = '';

if ($command === 'こんにちは') {
    $response = 'こんにちは！今日はどんなご用件ですか？';
} elseif ($command === '天気は？') {
    $response = '今日の天気は晴れです！';
} elseif ($command !== '') {
    $response = 'ごめんなさい、その命令にはまだ対応していません。';
} else {
    $response = '命令を入力してください。';
}

echo json_encode(['response' => $response]);
exit;