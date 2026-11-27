<?php
// admin_status_lomba.php
require_once '../../config.php';
requireRole('admin');

$conn = connectDB();
$error = '';
$success = '';

// Process status update
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['action']) && $_POST['action'] == 'update_status') {
    $name = $_POST['name'];
    $status = $_POST['status'];
    $admin_id = $_SESSION['user_id']; // Assuming you store the admin's ID in session
    
    // Update the status
    $stmt = $conn->prepare("UPDATE status_lomba SET status = ?, updated_by = ? WHERE name = ?");
    $stmt->bind_param("sis", $status, $admin_id, $name);
    
    if ($stmt->execute()) {
        $success = "Status lomba berhasil diperbarui!";
    } else {
        $error = "Gagal memperbarui status lomba: " . $conn->error;
    }
}

// Fetch current status
$kota_status = "open";
$kabupaten_status = "open";

$stmt = $conn->prepare("SELECT name, status FROM status_lomba WHERE name IN ('kota_semarang', 'kabupaten_semarang')");
$stmt->execute();
$result = $stmt->get_result();

while ($row = $result->fetch_assoc()) {
    if ($row['name'] == 'kota_semarang') {
        $kota_status = $row['status'];
    } elseif ($row['name'] == 'kabupaten_semarang') {
        $kabupaten_status = $row['status'];
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="shortcut icon" href="../../../assets/logoFLS3N.png" type="image/x-icon">
    <title>Kelola Status Lomba - Sistem Penilaian Karya Siswa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background-color: #212529;
            color: white;
            position: sticky;
            top: 0;
        }
        .sidebar a {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: color 0.3s;
        }
        .sidebar a:hover {
            color: white;
        }
        .sidebar .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }
        .sidebar .nav-item {
            margin-bottom: 5px;
        }
        .content {
            padding: 20px;
        }
        .status-card {
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }
        .status-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
        }
        .status-header {
            padding: 15px 20px;
            border-radius: 10px 10px 0 0;
            color: white;
            font-weight: bold;
        }
        .status-header.kota {
            background: linear-gradient(90deg, #ef4444, #f87171);
        }
        .status-header.kabupaten {
            background: linear-gradient(90deg, #3b82f6, #60a5fa);
        }
        .status-body {
            padding: 20px;
        }
        .status-badge {
            font-size: 0.85rem;
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: bold;
            display: inline-block;
            margin-bottom: 10px;
        }
        .status-badge.open {
            background-color: #dcfce7;
            color: #16a34a;
            border: 1px solid #86efac;
        }
        .status-badge.closed {
            background-color: #fee2e2;
            color: #ef4444;
            border: 1px solid #fecaca;
        }
        .status-description {
            margin-bottom: 20px;
            color: #6b7280;
        }
        .toggle-container {
            display: flex;
            align-items: center;
        }
        .toggle-switch {
            position: relative;
            display: inline-block;
            width: 60px;
            height: 34px;
            margin-right: 15px;
        }
        .toggle-switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }
        .toggle-slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            transition: .4s;
            border-radius: 34px;
        }
        .toggle-slider:before {
            position: absolute;
            content: "";
            height: 26px;
            width: 26px;
            left: 4px;
            bottom: 4px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }
        input:checked + .toggle-slider {
            background-color: #10b981;
        }
        input:focus + .toggle-slider {
            box-shadow: 0 0 1px #10b981;
        }
        input:checked + .toggle-slider:before {
            transform: translateX(26px);
        }
        .toggle-label {
            font-weight: 600;
        }
        .update-info {
            font-size: 0.85rem;
            color: #6b7280;
            margin-top: 10px;
            font-style: italic;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 px-0 sidebar">
                <div class="d-flex flex-column p-3">
                    <a href="../../admin_dashboard" class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-white text-decoration-none">
                        <span class="fs-4">Admin Panel</span>
                    </a>
                    <hr>
                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="../../admin_dashboard" class="nav-link">
                                <i class="fas fa-home me-2"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_cabang_lomba" class="nav-link">
                                <i class="fas fa-trophy me-2"></i> Cabang Lomba
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_kelola_peserta" class="nav-link">
                                <i class="fas fa-user-tie me-2"></i> Kelola Peserta
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_peserta_kota" class="nav-link">
                                <i class="fas fa-users me-2"></i> Peserta Kota
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_peserta_kabupaten" class="nav-link">
                                <i class="fas fa-users me-2"></i> Peserta Kabupaten
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_juri" class="nav-link">
                                <i class="fas fa-user-tie me-2"></i> Kelola Juri
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_penilaian" class="nav-link">
                                <i class="fas fa-star me-2"></i> Hasil Penilaian
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="../admin_status_lomba" class="nav-link active">
                                <i class="fas fa-toggle-on me-2"></i> Status Lomba
                            </a>
                        </li>
                    </ul>
                    <hr>
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle" id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fas fa-user-circle me-2 fs-5"></i>
                            <strong><?php echo $_SESSION['nama']; ?></strong>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-dark text-small shadow" aria-labelledby="dropdownUser1">
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="../../logout.php">Logout</a></li>
                        </ul>
                    </div>
                </div>
            </div>
            
            <!-- Content -->
            <div class="col-md-9 col-lg-10 content">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">Kelola Status Lomba</h1>
                </div>
                
                <?php if (!empty($error)): ?>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <?php echo $error; ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <?php endif; ?>
                
                <?php if (!empty($success)): ?>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <?php echo $success; ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <?php endif; ?>
                
                <div class="row">
                    <div class="col-lg-6">
                        <div class="card status-card">
                            <div class="status-header kota">
                                <i class="fas fa-city me-2"></i> Lomba FLS3N Kota Semarang
                            </div>
                            <div class="status-body">
                                <div class="status-badge <?php echo $kota_status; ?>">
                                    <?php echo ($kota_status == 'open') ? 'DIBUKA' : 'DITUTUP'; ?>
                                </div>
                                <div class="status-description">
                                    <p>Mengontrol status pendaftaran dan akses lomba untuk peserta dari Kota Semarang. 
                                    Ketika ditutup, peserta tidak dapat mendaftar atau mengakses lomba.</p>
                                </div>
                                
                                <form method="post" action="" id="form-kota">
                                    <input type="hidden" name="action" value="update_status">
                                    <input type="hidden" name="name" value="kota_semarang">
                                    <input type="hidden" name="status" id="status-kota" value="<?php echo $kota_status; ?>">
                                    
                                    <div class="toggle-container">
                                        <label class="toggle-switch">
                                            <input type="checkbox" id="toggle-kota" <?php echo ($kota_status == 'open') ? 'checked' : ''; ?>>
                                            <span class="toggle-slider"></span>
                                        </label>
                                        <span class="toggle-label" id="label-kota">
                                            <?php echo ($kota_status == 'open') ? 'Lomba Dibuka' : 'Lomba Ditutup'; ?>
                                        </span>
                                    </div>
                                    
                                    <?php
                                    // Get last update information
                                    $stmt = $conn->prepare("SELECT sl.updated_at, u.nama_lengkap FROM status_lomba sl 
                                                           LEFT JOIN users u ON sl.updated_by = u.id 
                                                           WHERE sl.name = 'kota_semarang'");
                                    $stmt->execute();
                                    $result = $stmt->get_result();
                                    if ($row = $result->fetch_assoc()) {
                                        echo '<div class="update-info">Terakhir diperbarui: ' . date('d-m-Y H:i', strtotime($row['updated_at']));
                                        if (!empty($row['nama_lengkap'])) {
                                            echo ' oleh ' . $row['nama_lengkap'];
                                        }
                                        echo '</div>';
                                    }
                                    ?>
                                </form>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-lg-6">
                        <div class="card status-card">
                            <div class="status-header kabupaten">
                                <i class="fas fa-map-marked-alt me-2"></i> Lomba FLS3N Kabupaten Semarang
                            </div>
                            <div class="status-body">
                                <div class="status-badge <?php echo $kabupaten_status; ?>">
                                    <?php echo ($kabupaten_status == 'open') ? 'DIBUKA' : 'DITUTUP'; ?>
                                </div>
                                <div class="status-description">
                                    <p>Mengontrol status pendaftaran dan akses lomba untuk peserta dari Kabupaten Semarang. 
                                    Ketika ditutup, peserta tidak dapat mendaftar atau mengakses lomba.</p>
                                </div>
                                
                                <form method="post" action="" id="form-kabupaten">
                                    <input type="hidden" name="action" value="update_status">
                                    <input type="hidden" name="name" value="kabupaten_semarang">
                                    <input type="hidden" name="status" id="status-kabupaten" value="<?php echo $kabupaten_status; ?>">
                                    
                                    <div class="toggle-container">
                                        <label class="toggle-switch">
                                            <input type="checkbox" id="toggle-kabupaten" <?php echo ($kabupaten_status == 'open') ? 'checked' : ''; ?>>
                                            <span class="toggle-slider"></span>
                                        </label>
                                        <span class="toggle-label" id="label-kabupaten">
                                            <?php echo ($kabupaten_status == 'open') ? 'Lomba Dibuka' : 'Lomba Ditutup'; ?>
                                        </span>
                                    </div>
                                    
                                    <?php
                                    // Get last update information
                                    $stmt = $conn->prepare("SELECT sl.updated_at, u.nama_lengkap FROM status_lomba sl 
                                                           LEFT JOIN users u ON sl.updated_by = u.id 
                                                           WHERE sl.name = 'kabupaten_semarang'");
                                    $stmt->execute();
                                    $result = $stmt->get_result();
                                    if ($row = $result->fetch_assoc()) {
                                        echo '<div class="update-info">Terakhir diperbarui: ' . date('d-m-Y H:i', strtotime($row['updated_at']));
                                        if (!empty($row['nama_lengkap'])) {
                                            echo ' oleh ' . $row['nama_lengkap'];
                                        }
                                        echo '</div>';
                                    }
                                    ?>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row mt-4">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header bg-info text-white">
                                <i class="fas fa-info-circle me-2"></i> Informasi Status Lomba
                            </div>
                            <div class="card-body">
                                <h5 class="card-title">Bagaimana cara kerja status lomba?</h5>
                                <ul>
                                    <li>Status lomba mengontrol apakah peserta dapat mendaftar dan mengakses lomba dari domisili tertentu.</li>
                                    <li>Ketika status lomba <strong>DIBUKA</strong>, peserta dapat mendaftar dan mengakses lomba seperti biasa.</li>
                                    <li>Ketika status lomba <strong>DITUTUP</strong>, tombol "Masuk Dashboard" pada halaman utama akan dinonaktifkan dan pesan akan ditampilkan menginformasikan bahwa pendaftaran telah ditutup.</li>
                                    <li>Perubahan status akan langsung terlihat pada halaman utama website.</li>
                                    <li>Menutup status lomba tidak akan menghapus data peserta atau lomba yang sudah ada.</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Script for Kota toggle
        document.getElementById('toggle-kota').addEventListener('change', function() {
            const statusInput = document.getElementById('status-kota');
            const label = document.getElementById('label-kota');
            
            if (this.checked) {
                statusInput.value = 'open';
                label.textContent = 'Lomba Dibuka';
            } else {
                statusInput.value = 'closed';
                label.textContent = 'Lomba Ditutup';
            }
            
            // Submit the form
            document.getElementById('form-kota').submit();
        });
        
        // Script for Kabupaten toggle
        document.getElementById('toggle-kabupaten').addEventListener('change', function() {
            const statusInput = document.getElementById('status-kabupaten');
            const label = document.getElementById('label-kabupaten');
            
            if (this.checked) {
                statusInput.value = 'open';
                label.textContent = 'Lomba Dibuka';
            } else {
                statusInput.value = 'closed';
                label.textContent = 'Lomba Ditutup';
            }
            
            // Submit the form
            document.getElementById('form-kabupaten').submit();
        });
        
        // Auto-hide alerts after 5 seconds
        window.addEventListener('DOMContentLoaded', (event) => {
            setTimeout(() => {
                const alerts = document.querySelectorAll('.alert');
                alerts.forEach(alert => {
                    const bsAlert = new bootstrap.Alert(alert);
                    bsAlert.close();
                });
            }, 5000);
        });
    </script>
</body>
</html>

<?php $conn->close(); ?>