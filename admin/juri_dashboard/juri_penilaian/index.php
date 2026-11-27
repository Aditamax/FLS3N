<?php
// juri_penilaian.php
require_once '../../config.php';
requireRole('juri');

$conn = connectDB();
$id_cabang_lomba = $_SESSION['id_cabang_lomba'];
$id_juri = $_SESSION['user_id'];
$domisili_juri = $_SESSION['domisili']; // Domisili juri (kota/kabupaten)
$error = '';
$success = '';

// Query dasar untuk mengambil penilaian oleh juri sesuai domisili
$sql_base = "SELECT p.*, 
              CASE 
                  WHEN p.domisili = 'kota' THEN dk.Nama_Peserta 
                  ELSE dkb.Nama_Peserta 
              END as nama_peserta,
              CASE 
                  WHEN p.domisili = 'kota' THEN dk.Nama_Sekolah
                  ELSE dkb.Nama_Sekolah
              END as nama_sekolah,
              cl.Bidang_Lomba
            FROM penilaian p
            LEFT JOIN domisilikota dk ON p.nisn_peserta = dk.NISN AND p.domisili = 'kota'
            LEFT JOIN domisilikabupaten dkb ON p.nisn_peserta = dkb.NISN AND p.domisili = 'kabupaten'
            LEFT JOIN cabang_lomba cl ON p.id_cabang_lomba = cl.ID
            WHERE p.id_juri = ? AND p.domisili = ? ";

// Tambahkan pengurutan
$sql_base .= " ORDER BY p.updated_at DESC";

$stmt = $conn->prepare($sql_base);
$stmt->bind_param("is", $id_juri, $domisili_juri);
$stmt->execute();
$result = $stmt->get_result();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="shortcut icon" href="../../../assets/logoFLS3N.png" type="image/x-icon">
    <title>Penilaian Saya - Sistem Penilaian Karya Siswa</title>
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
        /* CSS untuk pencetakan */
        .print-header {
    display: none; /* Sembunyikan di tampilan normal */
}
    @media print {
        body {
            padding: 20px;
            font-size: 12pt;
        }
        .sidebar, .dropdown, .btn, .input-group, 
        .alert, .no-print, footer, .modal,
        .btn-print, [data-bs-toggle], .btn-close {
            display: none !important;
        }
        .content {
            width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
        }
        .card {
            border: none !important;
            box-shadow: none !important;
        }
        .card-body {
            padding: 0 !important;
        }
        table {
            width: 100% !important;
            border-collapse: collapse !important;
        }
        th, td {
            border: 1px solid #ddd !important;
            padding: 8px !important;
            text-align: left !important;
        }
        thead {
            background-color: #f2f2f2 !important;
        }
        h1 {
            text-align: center !important;
            margin-bottom: 20px !important;
            font-size: 18pt !important;
        }
        /* Tambahkan header untuk tampilan cetak */
        .print-header {
            display: none;
        }
        @media print {
            .print-header {
                display: block;
                text-align: center;
                margin-bottom: 20px;
            }
            .print-header h2 {
                margin-bottom: 5px;
            }
            .print-header p {
                margin-bottom: 5px;
            }
        }
        /* Kolom aksi disembunyikan saat mencetak */
        .table th:last-child, 
        .table td:last-child {
            display: none !important;
        }
    }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 px-0 sidebar">
                <div class="d-flex flex-column p-3">
                    <a href="../../juri_dashboard" class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-white text-decoration-none">
                        <span class="fs-4">Panel Juri</span>
                    </a>
                    <hr>
                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="../../juri_dashboard" class="nav-link">
                                <i class="fas fa-home me-2"></i> Dashboard
                            </a>
                        </li>
                        <?php if ($domisili_juri == 'kota'): ?>
                        <li class="nav-item">
                            <a href="../juri_peserta_kota" class="nav-link">
                                <i class="fas fa-users me-2"></i> Peserta Kota
                            </a>
                        </li>
                        <?php endif; ?>
                        <?php if ($domisili_juri == 'kabupaten'): ?>
                        <li class="nav-item">
                            <a href="../juri_peserta_kabupaten" class="nav-link">
                                <i class="fas fa-users me-2"></i> Peserta Kabupaten
                            </a>
                        </li>
                        <?php endif; ?>
                        <li class="nav-item">
                            <a href="../juri_penilaian" class="nav-link active">
                                <i class="fas fa-star me-2"></i> Penilaian Saya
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
    <!-- Header untuk tampilan cetak saja -->
    <div class="print-header">
        <h2>Laporan Penilaian Karya Siswa</h2>
        <p>Juri: <?php echo $_SESSION['nama']; ?></p>
        <p>Domisili: <?php echo ucfirst($domisili_juri); ?></p>
    </div>
    
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Penilaian Saya - <?php echo ucfirst($domisili_juri); ?></h1>
        <button class="btn btn-outline-primary btn-print" onclick="window.print()">
            <i class="fas fa-print me-1"></i> Cetak Penilaian
        </button>
    </div>
                
                <?php if (!empty($error)): ?>
                    <div class="alert alert-danger"><?php echo $error; ?></div>
                <?php endif; ?>
                
                <?php if (!empty($success)): ?>
                    <div class="alert alert-success"><?php echo $success; ?></div>
                <?php endif; ?>
                
                <div class="card">
                    <div class="card-body">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <div class="input-group">
                                    <input type="text" class="form-control" id="searchInput" placeholder="Cari peserta...">
                                    <button class="btn btn-outline-secondary" type="button">
                                        <i class="fas fa-search"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                        
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>NISN</th>
                                        <th>Nama Peserta</th>
                                        <th>Sekolah</th>
                                        <th>Cabang Lomba</th>
                                        <th>Nilai Total</th>
                                        <th>Waktu Penilaian</th>
                                        <th>Aksi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    if ($result->num_rows > 0) {
                                        while($row = $result->fetch_assoc()) {
                                            echo "<tr>";
                                            echo "<td>" . $row["nisn_peserta"] . "</td>";
                                            echo "<td>" . $row["nama_peserta"] . "</td>";
                                            echo "<td>" . $row["nama_sekolah"] . "</td>";
                                            echo "<td>" . $row["Bidang_Lomba"] . "</td>";
                                            echo "<td><strong>" . number_format($row["total_nilai"], 2) . "</strong></td>";
                                            echo "<td>" . date('d-m-Y H:i', strtotime($row["updated_at"])) . "</td>";
                                            echo "<td>";
                                            echo "<button type='button' class='btn btn-sm btn-info' data-bs-toggle='modal' data-bs-target='#detailModal' 
                                                  data-id='" . $row["id"] . "'
                                                  data-nisn='" . $row["nisn_peserta"] . "'
                                                  data-nama='" . $row["nama_peserta"] . "'
                                                  data-teknik='" . $row["nilai_teknik"] . "'
                                                  data-penampilan='" . $row["nilai_penampilan"] . "'
                                                  data-kreativitas='" . $row["nilai_kreativitas"] . "'
                                                  data-total='" . $row["total_nilai"] . "'
                                                  data-catatan='" . htmlspecialchars($row["catatan"], ENT_QUOTES) . "'>
                                                  <i class='fas fa-info-circle me-1'></i> Detail</button>";
                                                  
                                            
                                            echo "</td>";
                                            echo "</tr>";
                                        }
                                    } else {
                                        echo "<tr><td colspan='7' class='text-center'>Belum ada penilaian</td></tr>";
                                    }
                                    ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Modal Detail Penilaian -->
    <div class="modal fade" id="detailModal" tabindex="-1" aria-labelledby="detailModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="detailModalLabel">Detail Penilaian</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p><strong>Nama Peserta:</strong> <span id="detail-nama"></span></p>
                    <p><strong>NISN:</strong> <span id="detail-nisn"></span></p>
                    
                    <hr>
                    
                    <div class="row">
                        <div class="col-md-4">
                            <div class="card text-center mb-3">
                                <div class="card-body">
                                    <h6 class="card-title">Nilai Teknik</h6>
                                    <p class="card-text fs-4" id="detail-teknik"></p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center mb-3">
                                <div class="card-body">
                                    <h6 class="card-title">Nilai Penampilan</h6>
                                    <p class="card-text fs-4" id="detail-penampilan"></p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center mb-3">
                                <div class="card-body">
                                    <h6 class="card-title">Nilai Kreativitas</h6>
                                    <p class="card-text fs-4" id="detail-kreativitas"></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="card text-center mb-3">
                        <div class="card-body">
                            <h6 class="card-title">Nilai Total</h6>
                            <p class="card-text fs-3 fw-bold" id="detail-total"></p>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Catatan:</label>
                        <div class="border p-2 rounded" id="detail-catatan"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Tutup</button>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Script untuk mengisi modal detail
        document.getElementById('detailModal').addEventListener('show.bs.modal', function (event) {
            var button = event.relatedTarget;
            var nisn = button.getAttribute('data-nisn');
            var nama = button.getAttribute('data-nama');
            var teknik = button.getAttribute('data-teknik');
            var penampilan = button.getAttribute('data-penampilan');
            var kreativitas = button.getAttribute('data-kreativitas');
            var total = button.getAttribute('data-total');
            var catatan = button.getAttribute('data-catatan');
            
            document.getElementById('detail-nama').textContent = nama;
            document.getElementById('detail-nisn').textContent = nisn;
            document.getElementById('detail-teknik').textContent = teknik;
            document.getElementById('detail-penampilan').textContent = penampilan;
            document.getElementById('detail-kreativitas').textContent = kreativitas;
            document.getElementById('detail-total').textContent = total;
            document.getElementById('detail-catatan').textContent = catatan || '-';
        });
        
        // Pencarian
        document.getElementById('searchInput').addEventListener('keyup', function() {
            var filter = this.value.toLowerCase();
            var rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(function(row) {
                var text = row.textContent.toLowerCase();
                if (text.indexOf(filter) > -1) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        });
    </script>
</body>
</html>

<?php $conn->close(); ?>