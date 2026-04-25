<style>
h2,h1,h3{ padding:0;margin:0;}
h1 {font-size:22px;font-weight:bold}
h2 {font-size:22px;font-weight:normal}
#wrapper {
	width:780px;
	margin:0 auto;
}
#ol {margin:0}
#logo {
	width:95px;
	float:left;	
}
hr{border-bottom: 5px double #000;}
#cop {
	float:left;width:600px;text-align:center;
}

#kodepos{clear:both;text-align:right}
#header {clear:both;text-align:center}
.style1 {
	font-size: 16
}
.style2 {
	font-size: 24px;
}
</style>
<body onLoad="window.print()">
<div id="wrapper">
<div id="logo"><img src="../../kpu.jpg" width="135" height="110" /></div>
<div id="cop">
 	<h2 class="style1"><strong>KOMISI PEMILIHAN UMUM</strong></h2>
    <h1 class="style1"><strong>KABUPATEN KEPULAUAN YAPEN</strong></h1>
  Jalan Maluku - Serui 98211, Telp. (0983) 34104, Fax. (0983) 33385<br />
  Provinsi Papua </div>

</div>
<div id="kodepos"></div>
<hr />
<?php
include "../../config/koneksi.php";
include "../../config/fungsi_indotgl.php";
$qr=mysql_query("Select * FROM spt WHERE id_spt='$_GET[id]'");
$r=mysql_fetch_array($qr);
$ttd=mysql_query("Select * FROM ttdsurat");
$s=mysql_fetch_array($ttd);

echo "
<div id='header'>
<h2><u>SURAT PERINTAH TUGAS</u></h2>
NOMOR : $r[no_spt]
<div id='isi'>
<table>
<tr><td width='230' valign='top'>1. Pejabat Yang Memberi Perintah</td><td>: $r[pejabat_perintah]</td></tr><br></br>
</table>
</br><div style='float:left'>2. Pegawai Yang Diperintahkan	:</div>";

$value= explode("-",$r['id_pegawai']);
$no=0;
echo "<ol>";
	$qs=mysql_query("SELECT detail_nppt.id_detail,detail_nppt.id_nppt,detail_nppt.id_pegawai, pegawai.nip, pegawai.unitkerja, pegawai.nama, pangkat.pangkat, jabatan.jabatan FROM detail_nppt 
			JOIN pegawai ON detail_nppt.id_pegawai = pegawai.id_pegawai 
			JOIN pangkat ON pegawai.id_pangkat = pangkat.id_pangkat 
			JOIN jabatan ON pegawai.id_jabatan = jabatan.id_jabatan where detail_nppt.id_nppt= $r[id_nppt] ORDER BY detail_nppt.status_perintah ASC");
	while($t = mysql_fetch_array($qs)){ 
	$no++;
	
	
	echo "<table>
	<br>
			 <tr><td>&nbsp;&nbsp;&nbsp;Nama / NIP				</td><td>: $t[nama] / $t[nip]</td></tr>
			 <tr><td>&nbsp; &nbsp;Jabatan					</td><td>: $t[jabatan]</td></tr>
		     <tr><td>&nbsp; &nbsp;Pangkat/Gol					</td><td>: $t[pangkat]</td></tr></table>";
			 		
}
echo "</ol>";
echo "<table>
<tr><td width='230' valign='top'>3. Diperintahkan Untuk</td><td>: $r[tugas]</td></tr>
<tr><td width='230' valign='top'>4. Dasar Surat Perintah</td><td>: $r[dasar_hukum]</td></tr>
<tr><td width='230' valign='top'>5. Tempat/Lokasi</td><td>: $r[tempat]</td></tr><br></br>
<tr><td width='230' valign='top'>6. Pembebanan Anggaran</td><td>: $r[pembebanan_anggaran]</td></tr>
<tr><td width='230' valign='top'>7. Hasil Tugas</td><td>: Hasil pelaksanaan tugas ini WAJIB dilaporkan kepada KPU Kabupaten Kepulauan Yapen melalui aplikasi e-SPPD paling lambat 2 (dua) hari kerja setelah pelaksanaan kegiatan</td></tr>
<tr><td width='230' valign='top'>8. Perhatian</td><td>: Surat Perintah Tugas ini diberikan untuk dilaksanakan dengan penuh tanggung jawab</td></tr>


</td></tr>
</table>

<div style='float:left'></div><br>";


echo "</ol>";



?>


</div>
<div style="width:300px;float:right;margin-top:10px;">
<p>&nbsp;</p>
<p>Ditetapkan di: Serui<br>
  <?php
  $qry=mysql_query("SELECT * FROM spt,nppt,pegawai,tujuan,jabatan,pangkat WHERE id_spt='$_GET[id]' AND spt.id_pegawai=pegawai.id_pegawai AND spt.id_nppt=nppt.id_nppt AND nppt.id_tujuan=tujuan.id_tujuan AND jabatan.id_jabatan=pegawai.id_jabatan AND pangkat.id_pangkat=pangkat.id_pangkat");
$r=mysql_fetch_array($qry);
$tgldibuat= tgl_indo ($r['tgl_dibuat']);
echo" <tr><td>Pada Tanggal	</td><td>: $tgldibuat</td></tr>";
?>
</p>
<div style="font-weight:bold;text-align:center">
	<p><?php echo "$s[jabatan]<br /></p>"; ?>
  <p>&nbsp;</p>
  <p><u><?php echo "$s[kabag]</u><br />"; ?>
    <?php echo "$s[pangkat]<br />"; ?>
    <?php echo "$s[nip_kabag]</p>"; ?>
</div>
</div>

</div>
