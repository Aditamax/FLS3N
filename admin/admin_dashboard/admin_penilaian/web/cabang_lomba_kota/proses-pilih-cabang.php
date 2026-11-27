<?php
session_start();
$conn = new mysqli('localhost', 'c2fls3n', '#Semarangfls',  'c2fls3n');

if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}

if(isset($_POST['cabang_lomba']) && isset($_POST['domisili'])) {
    $_SESSION['cabang_lomba'] = $conn->real_escape_string($_POST['cabang_lomba']);
    $_SESSION['domisili'] = $conn->real_escape_string($_POST['domisili']);
    header("Location: form-daftar");
    exit();
} else {
    header("Location: form-daftar");
    exit();
}
?>