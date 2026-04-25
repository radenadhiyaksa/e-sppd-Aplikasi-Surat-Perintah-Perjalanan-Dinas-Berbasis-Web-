<?php
session_start();
error_reporting(0);
include "../../config/koneksi.php";


$module=$_GET['module'];
$act=$_GET['act'];

if ($module=='nppt' AND $act=='hapus') {
	mysql_query("DELETE FROM nppt WHERE id_nppt='$_GET[id]'");
	mysql_query("DELETE FROM detail_nppt WHERE id_nppt = $_GET[id]");
	header('location:../../media.php?module='.$module);
}
elseif ($module=='nppt' AND $act=='editstatus') {
	if($_GET['status']=='Y') {
	 $sql=mysql_query("SELECT * FROM nppt WHERE id_nppt='$_GET[id]'");
	 $r=mysql_fetch_array($sql);

	 $no_spt= '../spt/';

	 $tanggal= date("d/m/Y");
	 $dasar_hukum = "....";
	 mysql_query("INSERT INTO spt (id_nppt,no_spt,id_pegawai,tugas,tgl_spt,dasar_hukum) values ('$_GET[id]','$no_spt','$r[id_pegawai]','$r[maksud]','$tanggal','$dasar_hukum')");
	 mysql_query("UPDATE nppt SET status='Y' WHERE id_nppt='$_GET[id]'");
	}else{
	 mysql_query("UPDATE nppt SET status='N' WHERE id_nppt='$_GET[id]'");
	}
  header('location:../../media.php?module='.$module);
}
elseif ($module=='nppt' AND $act=='input'){
	$banyak_pegawai = count($_POST['id_pegawai']);
	$hasil_cek = 0;
	$error = 1;

	$cek_tabel_pegawai = mysql_query("SELECT COUNT(id_detail) AS id FROM detail_nppt");
	$hasil_perhitungan = mysql_fetch_array($cek_tabel_pegawai);

	if($hasil_perhitungan['id'] == 0){
		$hasil_cek = 1;
		$banyak_pegawai = 1;
	}else{
		foreach($_POST['id_pegawai'] as $p){
			$query_cek = mysql_query("SELECT *
			FROM nppt a
			JOIN detail_nppt b ON a.id_nppt = b.id_nppt
			WHERE b.id_pegawai = $p
			AND DATE('".$_POST['tgl_pergi']."') <= a.tgl_kembali
			AND DATE('".$_POST['tgl_pergi']."') >= a.tgl_pergi");
			$baris = mysql_num_rows($query_cek);
			if($baris != 1){
				$hasil_cek ++;
			}
		}
	}

	if($hasil_cek == $banyak_pegawai){

		$error = 0;
		$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
		$transportasi = (count($_POST['id_transportasi']) > 0) ? implode('-', $_POST['id_transportasi']) : "";
		//Cek Pegawai Yang Berangkat Pada Tanggal Yang Sama
		$t=mysql_fetch_array(mysql_query("SELECT * FROM nppt WHERE id_pegawai Like '%$value%' ORDER BY tgl_kembali DESC"));
		$tanggal3 = "$_POST[tgl_pergi]";
		$tanggal1 = "$t[tgl_pergi]";
		$tanggal2 = "$t[tgl_kembali]";

		if ($transportasi == "") {
			echo "<script>alert('Pilih Transportasi Yang digunakan');window.location='../../media.php?module=tambahnppt'</script>";
		}else{
			$file_name = $_FILES['file']['name'];
			$file_size = $_FILES['file']['size'];
			$file_type = $_FILES['file']['type'];
			$file_tmp = $_FILES['file']['tmp_name'];
			$extension = pathinfo($file_name, PATHINFO_EXTENSION);
			$file_name = date('YmdHis').'.'.$extension;
			$path = "../../attachments/nppt/".$file_name;
			$allowed = array('image/png', 'image/x-citrix-png', 'image/x-png', 'image/jpeg', 'image/x-citrix-jpeg', 'application/pdf');

			if(in_array($file_type, $allowed)){
				if($file_size <= 5000000){ // 5 MB
					if(move_uploaded_file($file_tmp, $path)){
						mysql_query("INSERT INTO nppt(id_pegawai,id_tujuan,maksud,id_transportasi,lama,tgl_pergi,tgl_kembali,tgl_dibuat, id_pegawai_perintah, file)
							VALUES('$value','$_POST[tujuan]','$_POST[maksud]','$transportasi','$_POST[lama]','$_POST[tgl_pergi]','$_POST[tgl_kembali]','$_POST[tgl_dibuat]', $_POST[id_pemimpin], '".$file_name."')");
						$id_nppt = mysql_insert_id();

						foreach($_POST['id_pegawai'] as $d){
							if($_POST['id_pemimpin'] == $d)
							{
								mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($id_nppt, $d, 'Perintah')");
							}
							else{
								mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($id_nppt, $d, 'Pengikut')");
							}
						}
					}else{
						echo "<script>alert('Maaf, File gagal diupload');window.location='../../media.php?module=tambahnppt'</script>";
						exit();
					}
				}else{
					echo "<script>alert('Ukuran File yang diupload maksimal 1 MB');window.location='../../media.php?module=tambahnppt'</script>";
					exit();
				}
			}else{
				echo "<script>alert('Tipe File yang boleh diupload hanya PNG, JPG atau PDF');window.location='../../media.php?module=tambahnppt'</script>";
				exit();
			}
		}
	}
	if($error == 1){
		header('location:../../media.php?module=tambahnppt&hasil_cek=1');
	}else{
		header('location:../../media.php?module='.$module);
	}
}
elseif ($module=='nppt' AND $act=='update'){
	// Proses cek pegawai
	$banyak_pegawai = count($_POST['id_pegawai']);
	$hasil_cek = 0;
	$error = 1;

	foreach($_POST['id_pegawai'] as $p){
		$query_cek = mysql_query("SELECT *
		FROM nppt a
		JOIN detail_nppt b ON a.id_nppt = b.id_nppt
		WHERE b.id_pegawai = $p
		AND DATE('".$_POST['tgl_pergi']."') <= a.tgl_kembali
		AND DATE('".$_POST['tgl_pergi']."') >= a.tgl_pergi AND detail_nppt.id_nppt != $_POST[id]");
		$baris = mysql_num_rows($query_cek);
		if($baris != 1){
			$hasil_cek++;
		}
	}
	// akhir dari proses cek pegawai


	if($hasil_cek == $banyak_pegawai){
		if(empty($_FILES['file']['name'])){
			$error = 0;
			// proses simpan data
			$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
			$transportasi = (count($_POST['id_transportasi']) > 0) ? implode('-', $_POST['id_transportasi']) : "";
			mysql_query("UPDATE nppt SET id_pegawai='$value',
											id_tujuan ='$_POST[tujuan]',
											maksud ='$_POST[maksud]',
											id_transportasi ='$transportasi',
											lama = '$_POST[lama]',
											tgl_pergi ='$_POST[tgl_pergi]',
											tgl_kembali ='$_POST[tgl_kembali]',
											tgl_dibuat ='$_POST[tgl_dibuat]',
											id_pegawai_perintah = $_POST[id_pemimpin]
											WHERE id_nppt ='$_POST[id]'");
			mysql_query("DELETE FROM detail_nppt WHERE id_nppt = $_POST[id]");
			foreach($_POST['id_pegawai'] as $d){
				if($_POST['id_pemimpin'] == $d)
				{
					mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($_POST[id], $d, 'Perintah')");
				}
				else{
					mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($_POST[id], $d, 'Pengikut')");
				}
			}
			// akhir dari proses simpan data
		}else{
			$file_name = $_FILES['file']['name'];
			$file_size = $_FILES['file']['size'];
			$file_type = $_FILES['file']['type'];
			$file_tmp = $_FILES['file']['tmp_name'];
			$extension = pathinfo($file_name, PATHINFO_EXTENSION);
			$file_name = date('YmdHis').'.'.$extension;
			$path = "../../attachments/nppt/".$file_name;
			$allowed = array('image/png', 'image/x-citrix-png', 'image/x-png', 'image/jpeg', 'image/x-citrix-jpeg', 'application/pdf');

			if(in_array($file_type, $allowed)){
				if($file_size <= 5000000){ // 5 MB
					if(move_uploaded_file($file_tmp, $path)){
						unlink('../../attachments/nppt/'.$_POST['file']);

						$error = 0;
						// proses simpan data
						$value = (count($_POST['id_pegawai']) > 0) ? implode('-', $_POST['id_pegawai']) : "";
						$transportasi = (count($_POST['id_transportasi']) > 0) ? implode('-', $_POST['id_transportasi']) : "";
						mysql_query("UPDATE nppt SET id_pegawai='$value',
						  								id_tujuan ='$_POST[tujuan]',
														maksud ='$_POST[maksud]',
														id_transportasi ='$transportasi',
														lama = '$_POST[lama]',
														tgl_pergi ='$_POST[tgl_pergi]',
														tgl_kembali ='$_POST[tgl_kembali]',
														tgl_dibuat ='$_POST[tgl_dibuat]',
														id_pegawai_perintah = '$_POST[id_pemimpin]',
														file='".$file_name."'
														WHERE id_nppt ='$_POST[id]'");
						mysql_query("DELETE FROM detail_nppt WHERE id_nppt = $_POST[id]");
						foreach($_POST['id_pegawai'] as $d){
							if($_POST['id_pemimpin'] == $d)
							{
								mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($_POST[id], $d, 'Perintah')");
							}
							else{
								mysql_query("INSERT INTO detail_nppt (id_nppt, id_pegawai, status_perintah) VALUES ($_POST[id], $d, 'Pengikut')");
							}
						}
						// akhir dari proses simpan data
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
	}

	if($error == 1){
		header('location:../../media.php?module=nppt&act=editnppt&id='.$_POST['id'].'&hasil_cek=1');
	}else{
		header('location:../../media.php?module='.$module);
	}
}elseif ($module=='nppt' AND $act=='download'){
	$query = "SELECT file FROM nppt WHERE id_nppt='".$_GET['id']."'";
	$sql = mysql_query($query);
	$data = mysql_fetch_array($sql);
	$file = "../../attachments/nppt/".$data['file'];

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
