<?php
require "../koneksi.php";
include "../database.php";
include "../fungsi.php";

if (!isset($_GET['id_proses'])) {
    die("ID proses tidak ditemukan");
}

$id_proses = $_GET['id_proses'];
$db_object = new database();
?>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Laporan Hasil Apriori</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            font-size: 12px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #000;
            padding: 6px;
            text-align: center;
        }
        th {
            background: #f2f2f2;
        }
        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>

<body>

<center>
    <h3>LAPORAN HASIL PROSES APRIORI</h3>
    <hr width="50%">
</center>

<?php
$sql = "SELECT * FROM proses_log WHERE id_proses='$id_proses'";
$q = $db_object->db_query($sql);
$proses = $db_object->db_fetch_array($q);
?>

<p>
    <strong>Tanggal Transaksi :</strong>
    <?= format_date2($proses['tanggal_mulai']) ?>
    s/d
    <?= format_date2($proses['tanggal_akhir']) ?>
    <br>
    <strong>Min Support :</strong> <?= $proses['min_support'] ?> <br>
    <strong>Min Confidence :</strong> <?= $proses['min_confidence'] ?>
</p>

<table>
    <thead>
        <tr>
            <th>No</th>
            <th>Rule</th>
            <th>Confidence</th>
        </tr>
    </thead>
    <tbody>
    <?php
    $no = 1;
    $sql = "SELECT * FROM confidence
        WHERE id_proses='$id_proses'
        AND lolos = 1
        AND from_itemset IN (2,3)";
    $query = $db_object->db_query($sql);

    while ($row = $db_object->db_fetch_array($query)) {
    ?>
        <tr>
            <td><?= $no++ ?></td>
            <td>
                Jika konsumen membeli <b><?= $row['kombinasi1'] ?></b>,
                maka konsumen juga akan membeli <b><?= $row['kombinasi2'] ?></b>
            </td>
            <td><?= $row['confidence'] ?>%</td>
        </tr>
    <?php } ?>
    </tbody>
</table>

<br><br>

<script>
    window.print();
</script>

</body>
</html>