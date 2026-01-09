<?php
class database {

    private $servername;
    private $user_db;
    private $password_db;
    private $database;
    private $koneksi;

    // ================= CONSTRUCTOR =================
    public function __construct() {
        $this->load_conf_db();
        $this->connect_db();
    }

    // ================= LOAD KONFIG =================
    private function load_conf_db() {
        $path = dirname(__FILE__) . '/koneksi.php';

        if (!file_exists($path)) {
            die("File koneksi.php tidak ditemukan");
        }

        $conf = include $path;

        $this->servername  = $conf['host'];
        $this->database    = $conf['dbname'];
        $this->user_db     = $conf['username'];
        $this->password_db = $conf['password'];
    }

    // ================= KONEKSI DATABASE =================
    private function connect_db() {
        $this->koneksi = mysqli_connect(
            $this->servername,
            $this->user_db,
            $this->password_db,
            $this->database
        );

        if (!$this->koneksi) {
            die("Koneksi database gagal: " . mysqli_connect_error());
        }

        return $this->koneksi;
    }

    // ================= QUERY =================
    public function db_query($sql) {
        return mysqli_query($this->koneksi, $sql);
    }

    public function db_error() {
        return mysqli_error($this->koneksi);
    }

    public function db_fetch_array($result) {
        return mysqli_fetch_array($result);
    }

    public function db_num_rows($result) {
        return mysqli_num_rows($result);
    }

    public function db_insert_id() {
        return mysqli_insert_id($this->koneksi);
    }

    // ================= CRUD =================
    public function insert_record($table, array $val_cols) {
        $field = implode("`, `", array_keys($val_cols));
        $values = "'" . implode("','", array_values($val_cols)) . "'";

        $sql = "INSERT INTO $table (`$field`) VALUES ($values)";
        return $this->db_query($sql);
    }

    public function delete_record($table, array $val_cols) {
        $where = [];
        foreach ($val_cols as $key => $value) {
            $where[] = "$key = '$value'";
        }

        $sql = "DELETE FROM $table WHERE " . implode(" AND ", $where);
        return $this->db_query($sql);
    }

    public function update_record($table, array $set_val_cols, array $cod_val_cols) {
        $set = [];
        foreach ($set_val_cols as $key => $value) {
            $set[] = "$key = '$value'";
        }

        $where = [];
        foreach ($cod_val_cols as $key => $value) {
            $where[] = "$key = '$value'";
        }

        $sql = "UPDATE $table SET " . implode(", ", $set) .
               " WHERE " . implode(" AND ", $where);

        return $this->db_query($sql);
    }

    // ================= UTIL =================
    public function count_data($table, $field, $where = '') {
        $sql = "SELECT COUNT($field) AS total FROM $table";
        if (!empty($where)) {
            $sql .= " WHERE $where";
        }

        $result = $this->db_query($sql);
        $row = $this->db_fetch_array($result);
        return $row['total'];
    }

    public function display_table_all_column($table, $where = '', $sort = '') {
        $sql = "SELECT * FROM $table";
        if (!empty($where)) {
            $sql .= " WHERE $where";
        }
        if (!empty($sort)) {
            $sql .= " ORDER BY $sort";
        }

        return $this->db_query($sql);
    }

    public function find_in_table($table, $columns = "*", $where = '') {
        $sql = "SELECT $columns FROM $table $where";
        $result = $this->db_query($sql);
        return $this->db_fetch_array($result);
    }

    public function cek_data_is_in_table($table, $field, $value) {
        $sql = "SELECT COUNT(*) AS total FROM $table WHERE $field='$value'";
        $result = $this->db_query($sql);
        $row = $this->db_fetch_array($result);
        return $row['total'] > 0;
    }
}
?>
