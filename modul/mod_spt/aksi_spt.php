<?php
session_start();
include "../../config/koneksi.php";

$module=$_GET['module'];
$act=$_GET['act'];

if ($module=='spt' AND $act=='hapus') {
	mysql_query("DELETE FROM spt WHERE id_spt='$_GET[id]'");
	header('location:../../media.php?module='.$module);
}
elseif ($module=='spt' AND $act=='input'){
	$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";

	mysql_query("INSERT INTO spt(id_pegawai,no_spt,pejabat_perintah,tugas,pembebanan_anggaran,dasar_hukum,tempat)
		VALUES('$value','$_POST[no_spt]','$_POST[pejabat_perintah]','$_POST[tugas]','$_POST[pembebanan_anggaran]','$_POST[dasar_hukum]','$_POST[tempat]')");

	header('location:../../media.php?module='.$module);
}
elseif ($module=='spt' AND $act=='update'){
	if(empty($_FILES['file']['name'])){
		$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
		mysql_query("UPDATE spt SET id_pegawai  = '$value',
				no_spt = '$_POST[no_spt]',
				pejabat_perintah = '$_POST[pejabat_perintah]',
				tugas = '$_POST[tugas]',
				dasar_hukum = '$_POST[dasar_hukum]',
				tempat = '$_POST[tempat]',
				pembebanan_anggaran = '$_POST[pembebanan_anggaran]'
			WHERE  id_spt    = '$_POST[id]'");

		header('location:../../media.php?module='.$module);
	}else{
		$file_name = $_FILES['file']['name'];
		$file_size = $_FILES['file']['size'];
		$file_type = $_FILES['file']['type'];
		$file_tmp = $_FILES['file']['tmp_name'];
		$extension = pathinfo($file_name, PATHINFO_EXTENSION);
		$file_name = date('YmdHis').'.'.$extension;
		$path = "../../attachments/spt/".$file_name;
		$allowed = array('image/png', 'image/x-citrix-png', 'image/x-png', 'image/jpeg', 'image/x-citrix-jpeg', 'application/pdf');

		if(in_array($file_type, $allowed)){
			if($file_size <= 5000000){ // 5 MB
				if(move_uploaded_file($file_tmp, $path)){
					unlink('../../attachments/spt/'.$_POST['file']);

					$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
					mysql_query("UPDATE spt SET id_pegawai  = '$value',
							no_spt = '$_POST[no_spt]',
							pejabat_perintah = '$_POST[pejabat_perintah]',
							tugas = '$_POST[tugas]',
							dasar_hukum = '$_POST[dasar_hukum]',
							tempat = '$_POST[tempat]',
							pembebanan_anggaran = '$_POST[pembebanan_anggaran]',
							file='$file_name'
						WHERE  id_spt    = '$_POST[id]'");

					header('location:../../media.php?module='.$module);
				}else{
					echo "<script>alert('Maaf, File gagal diupload');window.location='../../media.php?module=nppt&act=editnppt&id=".$_POST['id']."'</script>";
					exit();
				}
			}else{
				echo "<script>alert('Ukuran File yang diupload maksimal 1 MB');window.location='../../media.php?module=nppt&act=editnppt&id=".$_POST['id']."'</script>";
				exit();
			}
		}else{
			echo "<script>alert('Tipe File yang boleh diupload hanya PNG, JPG atau PDF');window.location='../../media.php?module=nppt&act=editnppt&id=".$_POST['id']."'</script>";
			exit();
		}
	}
}elseif ($module=='spt' AND $act=='download'){
	$query = "SELECT file FROM spt WHERE id_spt='".$_GET['id']."'";
	$sql = mysql_query($query);
	$data = mysql_fetch_array($sql);
	$file = "../../attachments/spt/".$data['file'];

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
