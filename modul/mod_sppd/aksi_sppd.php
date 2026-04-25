<?php
session_start();
include "../../config/koneksi.php";

$module=$_GET['module'];
$act=$_GET['act'];


if ($module=='sppd' AND $act=='hapus') {
	mysql_query("DELETE FROM sppd WHERE id_sppd='$_GET[id]'");
  header('location:../../media.php?module='.$module);
}
elseif ($module=='sppd' AND $act=='input'){
	 $no_sppd= '../sppd/';
	 
      $tanggal= date("d/m/Y");

	$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
	  mysql_query("INSERT INTO sppd(id_pegawai,id_nppt,no_sppd,pemberi_perintah,instansi,mata_anggaran,keterangan,tgl_sppd)
	  VALUES('$value','$_POST[id_nppt]','$_POST[no_sppd]','$_POST[pemberi_perintah]','$_POST[instansi]','$_POST[mata_anggaran]','$_POST[keterangan]','$tanggal')");
	  

  header('location:../../media.php?module='.$module);
}
elseif ($module=='sppd' AND $act=='upload') {
	$file_name = $_FILES['file']['name'];
	$file_size = $_FILES['file']['size'];
	$file_type = $_FILES['file']['type'];
	$file_tmp = $_FILES['file']['tmp_name'];
	$extension = pathinfo($file_name, PATHINFO_EXTENSION);
	$file_name = date('YmdHis').'.'.$extension;
	$path = "../../attachments/sppd/".$file_name;
	$allowed = array('image/png', 'image/x-citrix-png', 'image/x-png', 'image/jpeg', 'image/x-citrix-jpeg', 'application/pdf');

	if(in_array($file_type, $allowed)){
		if($file_size <= 5000000){ // 5 MB
			if(move_uploaded_file($file_tmp, $path)){
				unlink('../../attachments/sppd/'.$_POST['file']);
				mysql_query("UPDATE sppd SET file='$file_name' WHERE  id_sppd    = '$_GET[id]'");

				header('location:../../media.php?module='.$module);
			}else{
				echo "<script>alert('Maaf, File gagal diupload');window.location='../../media.php?module=".$module."'</script>";
				exit();
			}
		}else{
			echo "<script>alert('Ukuran File yang diupload maksimal 1 MB');window.location='../../media.php?module=".$module."'</script>";
			exit();
		}
	}else{
		echo "<script>alert('Tipe File yang boleh diupload hanya PNG, JPG atau PDF');window.location='../../media.php?module=".$module."'</script>";
		exit();
	}
}elseif ($module=='sppd' AND $act=='download'){
	$query = "SELECT file FROM sppd WHERE id_sppd='".$_GET['id']."'";
	$sql = mysql_query($query);
	$data = mysql_fetch_array($sql);
	$file = "../../attachments/sppd/".$data['file'];
	

	header('Content-Description: File Transfer');
	header('Content-Type: application/octet-stream');
	header('Content-Disposition: attachment; filename='.basename($file));
	header('Content-Transfer-Encoding: binary');
	header('Expires: 0');
	header('Cache-Control: private');
	header('Pragma: private');
	header('Content-Length: ' . filesize($file));
	ob_clean();
	flush();
	readfile($file);
	exit;
}
?>
