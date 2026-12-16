<style type="text/css">

</style>
<?php
	include('../db.php');
	$id=$_GET['id'];
	$result = mysql_query("SELECT * FROM route where id='$id'");
		while($row = mysql_fetch_array($result))
			{
				$type=$row['type'];
				
				$route=$row['route'];
				$price=$row['price'];
				$seat=$row['numseats'];
				$time=$row['time'];
			}
?>
<form action="execeditroute.php" method="post">
	<input type="hidden" name="roomid" value="<?php echo $id=$_GET['id'] ?>">
	Bus Type:<br><input type="text" name="type" value="<?php echo $type ?>" class="ed"><br>
	
	Route:<br><input type="text" name="route" value="<?php echo $route ?>" class="ed"><br>
	Price:<br><textarea name="price" class="ed"><?php echo $price ?></textarea><br>
	Date:<br><input type="text" name="seat" value="<?php echo $seat ?>" class="ed"><br>
	Time:<br><input type="time" name="time" value="<?php echo $time ?>" class="ed"><br>
	<input type="submit" value="Edit" id="button1">
</form>