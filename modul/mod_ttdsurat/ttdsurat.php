<?php
$aksi="modul/mod_ttdsurat/aksi_ttdsurat.php";

switch($_GET[act]){
  // Tampil Pegawai
  default:
      $tampil = mysql_query("SELECT * FROM ttdsurat");
  echo   "<h2 align='center'>DATA PENANDATANGAN SURAT</h2>";
    echo "<table id=\"datatables\" class=\"display\">
          <thead><tr><th>No</th><th>Jabatan</th><th>Pimpinan</th><th>Pangkat/Gol</th><th>NIP</th><th>aksi</th></tr></thead>"; 
    $no=1;
	echo "<tbody>";
    while ($r=mysql_fetch_array($tampil)){
       echo "<tr style=\"background-color: #333333\"><td>$no</td>
              <td>$r[jabatan]</td>
             <td>$r[kabag]</td>
             <td>$r[pangkat]</td>
				  <td>$r[nip_kabag]</td>
             <td><a href=?module=ttdsurat&act=editttdsurat&id=$r[id]><img src=\"images/edit.png\" title=\"Edit\"/></a>
			 </a></td></tr>";
      $no++;
    }
    echo "</tbody></table>";
    break;
  case "editttdsurat":
    $edit=mysql_query("SELECT * FROM ttdsurat WHERE id='$_GET[id]'");
    $r=mysql_fetch_array($edit);

    echo "<div id='tengah'>
	<h2 align='center'>EDIT DATA PIMPINAN</h2>
	<fieldset>
          <form method=POST action=$aksi?module=ttdsurat&act=update>
          <input type=hidden name=id value='$r[id]'>
		  <table>
      <tr style=\"background-color: #333333\"><td width=150>Jabatan</td><td><input type=text name='jabatan' value='$r[jabatan]' size=45 required style=\"background-color: #333333\"/></td></tr>
          <tr style=\"background-color: #333333\"><td width=150>Pimpinan</td><td><input type=text name='kabag' value='$r[kabag]' size=45 required style=\"background-color: #333333\"/></td></tr>
          <tr style=\"background-color: #333333\"><td width=150>Pangkat/Gol</td><td><input type=text name='pangkat' value='$r[pangkat]' size=45 required style=\"background-color: #333333\"/></td></tr>
          <tr style=\"background-color: #333333\"><td>NIP</td><td><input type=text name='nip_kabag' value='$r[nip_kabag]' size=30 required 
		  style=\"background-color: #333333\"/></td></tr>
          <tr style=\"background-color: #333333\"><td></td><td><input type=submit name=submit value=Update  class='btn btn-success'>
                            <input type=button value=Batal onclick=self.history.back()  class='btn btn-warning'></td></tr>
          </table>
		  </form></fieldset></div>";     
    break;  
}
?>
