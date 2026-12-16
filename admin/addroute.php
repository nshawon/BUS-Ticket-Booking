<script type="text/javascript">
function validateForm()
{
var a=document.forms["addroom"]["type"].value;
if (a==null || a=="")
  {
  alert("Pls. Enter the Bus type");
  return false;
  }
  var a=document.forms["addroom"]["id"].value;
if (a==null || a=="")
  {
  alert("Pls. Enter the Bus ID");
  return false;
  }
var b=document.forms["addroom"]["route"].value;
if (b==null || b=="")
  {
  alert("Pls. Enter the Route");
  return false;
  }
 var c=document.forms["addroom"]["seat"].value;
if (c==null || c=="")
  {
  alert("Pls. enter the Seat Number");
  return false;
  }
var d=document.forms["addroom"]["price"].value;
if (d==null || d=="")
  {
  alert("Pls Enter the Price");
  return false;
  }
}
</script>

<style type="text/css">

</style>

<form action="addexec.php" method="post">
	Bus Type:<br><input type="text" name="type" class="ed"><br>
	Bus ID:<br><input type="text" name="id" class="ed"><br>
	Route:<br><input type="text" name="route" class="ed"><br>
	Price:<br><input type="text" name="price" class="ed"><br>
	Seat Number:<br><input type="text" name="seat" class="ed"><br>
	Time:<br><input type="text" name="time" class="ed" placeholder="time"><br>
	<input type="submit" value="Save" id="button1">
</form>
