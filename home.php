<div class="container-fluid">

  <!-- PAGE TITLE -->
  <div class="d-sm-flex align-items-center justify-content-between mb-4">
    <h1 class="h3 mb-0 text-gray-800">
      <i class="fas fa-home me-2"></i> Halaman Utama
    </h1>
  </div>

  <!-- WELCOME ALERT -->
  <div class="alert alert-success shadow-sm">
    <i class="fas fa-smile-beam me-2"></i>
    Selamat datang,
    <strong><?= $_SESSION['apriori_username']; ?></strong>
    di Sistem Data Mining Algoritma Apriori
  </div>

  <!-- HERO TITLE -->
  <div class="card shadow-sm mb-4">
    <div class="card-body text-center">
      <h4 class="fw-bold">
        IMPLEMENTASI DATA MINING DENGAN ALGORITMA APRIORI
      </h4>
      <p class="text-muted mb-0">
        Analisis Data Penjualan pada <b>AURA FROZEN FOOD</b>
      </p>
    </div>
  </div>

  <!-- PENGERTIAN -->
  <div class="card shadow-sm mb-4">
    <div class="card-header bg-success text-white">
      <i class="fas fa-book me-2"></i> Pengertian Algoritma Apriori
    </div>
    <div class="card-body">
      <p>
        Algoritma Apriori merupakan salah satu metode <b>Data Mining</b>
        yang digunakan untuk menemukan pola hubungan antar item
        dalam suatu dataset transaksi (association rule).
      </p>

      <div class="alert alert-warning">
        Algoritma ini banyak digunakan pada data transaksi (market basket analysis),
        misalnya untuk mengetahui kecenderungan pembelian konsumen
        berdasarkan data penjualan sebelumnya.
      </div>

      <ul>
        <li><b>Itemset</b> : Kumpulan satu atau lebih item dalam transaksi.</li>
        <li><b>Support</b> : Tingkat kemunculan itemset dalam seluruh transaksi.</li>
        <li><b>Frequent Itemset</b> : Itemset dengan support ≥ minimum support.</li>
        <li><b>Confidence</b> : Tingkat kekuatan hubungan antar item.</li>
        <li><b>Lift Ratio</b> : Ukuran validitas aturan asosiasi.</li>
      </ul>
    </div>
  </div>

  <!-- CARA KERJA -->
  <div class="card shadow-sm mb-4">
    <div class="card-header bg-success text-white">
      <i class="fas fa-cogs me-2"></i> Cara Kerja Algoritma Apriori
    </div>
    <div class="card-body">
      <ol>
        <li>Menentukan nilai <b>minimum support</b>.</li>
        <li>Menghitung support untuk 1-itemset.</li>
        <li>Menyeleksi itemset yang memenuhi minimum support.</li>
        <li>Membentuk kandidat itemset berikutnya (k-itemset).</li>
        <li>Mengulangi proses hingga tidak ada itemset yang memenuhi.</li>
        <li>Menghitung <b>confidence</b> untuk membentuk aturan asosiasi.</li>
      </ol>
    </div>
  </div>

  <!-- LIFT & KORELASI -->
  <div class="card shadow-sm mb-4">
    <div class="card-header bg-success text-white">
      <i class="fas fa-chart-line me-2"></i> Uji Lift & Korelasi
    </div>
    <div class="card-body">
      <p>
        <b>Lift Ratio</b> digunakan untuk mengukur kekuatan aturan asosiasi
        dan menentukan apakah aturan tersebut valid atau tidak.
      </p>

      <ul>
        <li>
          <b>Korelasi Positif</b> : Item sering muncul bersama.
        </li>
        <li>
          <b>Korelasi Negatif</b> : Item jarang muncul bersama.
        </li>
        <li>
          <b>Tidak Ada Korelasi</b> : Tidak ada hubungan signifikan antar item.
        </li>
      </ul>
    </div>
  </div>

  <!-- LOLOS / TIDAK -->
  <div class="card shadow-sm mb-4">
    <div class="card-header bg-success text-white">
      <i class="fas fa-check-circle me-2"></i> Kriteria Lolos Aturan
    </div>
    <div class="card-body">
      <p>
        <b>Lolos</b> : Itemset memenuhi nilai minimum support dan confidence.
      </p>
      <p>
        <b>Tidak Lolos</b> : Itemset tidak memenuhi salah satu atau kedua kriteria.
      </p>
    </div>
  </div>

</div>