<?php
include('db.php');
$id=$_GET['id'];
$result = mysql_query("SELECT * FROM route WHERE id='$id'");
while($row = mysql_fetch_array($result))
	{
	$seatnum=$row['numseats'];
	}
?>
<strong>BusSeat Layout</strong> <br>
<div style="border:5px solid black; padding:10px 5px; border-radius:5px; width: 120px;">
<?php
$N = $seatnum+1;
for($i=1; $i < $N; $i++)
{
echo '<input type="button" style="border:black; width:25px; padding:2px; margin:2px;" value="'.$i.'" />';
}
?>
</div>