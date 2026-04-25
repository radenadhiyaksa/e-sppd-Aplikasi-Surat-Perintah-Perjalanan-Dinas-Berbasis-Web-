<?php
session_start();
include "../../config/koneksi.php";

$module=$_GET[module];
$act=$_GET[act];

// Update pegawai
if ($module=='ttdsurat' AND $act=='update'){
    mysql_query("UPDATE ttdsurat SET jabatan  = '$_POST[jabatan]',
    							 kabag  = '$_POST[kabag]',
    							 pangkat  = '$_POST[pangkat]',
								 nip_kabag = '$_POST[nip_kabag]'
								 WHERE  id     = '$_POST[id]'");
	
  header('location:../../media.php?module='.$module);
}
?>

