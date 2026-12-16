<?php
	//Start session
	session_start();	
	//Unset the variables stored in session
	unset($_SESSION['SESS_MEMBER_ID']);
?>
<!DOCTYPE html  PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html >
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<title>BD_ONLINE_BUS_SERVICE</title>

<link rel="stylesheet" type="text/css" href="xres/css/style.css" />



<script src="js/jquery-1.5.min.js" type="text/javascript" charset="utf-8"></script>
<script src="vallenato/vallenato.js" type="text/javascript" charset="utf-8"></script>
<link rel="stylesheet" href="vallenato/vallenato.css" type="text/css" media="screen" charset="utf-8">
<style> 
            
            .clear {
                
                clear:both;
                
            }
            
            #menu-bar-container {
                
                border-top: 5px solid #CCCCCC;
				
                background-color: #BB1919;
                width:100%;
                height:100px;
                
            }
            
            #menu-bar {
                
                width:100%;
                margin:0 auto;
                
            }
			 h9 {
                
                padding:0;
                margin: 0;
                color:white;
                font-size: 40px;
                font-weight: normal;
                padding-top: 10px;
                float:left;
            }
  #menu-bar-2-container {
                
                background-color: #A91717;
                width: 100%;
                
            }
            
            #menu-bar-2 {
                
                width:1000px;
                margin-top:30px;
				margin-left:210px;
                height:40px;
                
            }
            
            #menu-bar-2 a {
                
                color: white;
                text-decoration: none;
                padding: 0 10px;
                border-right: 1px solid #BB4545;
                font-size:14px;
                position: relative;
                top: 10px;
                
            }
            
            #menu-bar-2 a:hover {
                
                text-decoration: underline;
                
            }
            #article-hr1 {
                
                border-top:3px solid #a91717;
				
                width:100%;
                
            }
			.footer{
				
				font-size: 12px;
                font-weight: normal;
				text-align: center;
				color: white;
				
			}
            			</style>
						

		
	<!--sa calendar-->	
		<script type="text/javascript" src="js/datepicker.js"></script>
        <link href="css/demo.css"       rel="stylesheet" type="text/css" />
        <link href="css/datepicker.css" rel="stylesheet" type="text/css" />
		<script type="text/javascript">
		
		function makeTwoChars(inp) 
		{
		    return String(inp).length < 2 ? "0" + inp : inp;
		}
		

		function initialiseInputs() 
		{
				// Clear any old values from the inputs (that might be cached by the browser after a page reload)
				document.getElementById("sd").value = "";
				document.getElementById("ed").value = "";

				// Add the onchange event handler to the start date input
				datePickerController.addEvent(document.getElementById("sd"), "change", setReservationDates);
		}

		var initAttempts = 0;

		function setReservationDates(e)
		{
				//  the datePickerController Object using a setTimeout
				// until they become available (a maximum of ten times in case something has gone horribly wrong)

				try
				{
						var sd = datePickerController.getDatePicker("sd");
						var ed = datePickerController.getDatePicker("ed");
				} 
				
				catch (err)
				{
						if(initAttempts++ < 10) setTimeout("setReservationDates()", 50);
						return;
				}

				// Check the value of the input is a date of the correct format
				var dt = datePickerController.dateFormat(this.value, sd.format.charAt(0) == "m");

				// If the input's value cannot be parsed as a valid date then return
				if(dt == 0) return;

				// At this stage we have a valid YYYYMMDD date

				// Grab the value set within the endDate input and parse it using the dateFormat method
				// N.B: The second parameter to the dateFormat function, if TRUE, tells the function to favour the m-d-y date format
				var edv = datePickerController.dateFormat(document.getElementById("ed").value, ed.format.charAt(0) == "m");

				// Set the low range of the second datePicker to be the date parsed from the first
				ed.setRangeLow( dt );
				
				// If there is a value already present within the end date input and it's smaller than the start date
				// then clear the end date value
				if(edv < dt) 
				{
						document.getElementById("ed").value = "";
				}
		}

		function removeInputEvents()
		{
				// Remove the onchange event handler set within the function initialiseInputs
				datePickerController.removeEvent(document.getElementById("sd"), "change", setReservationDates);
		}

		datePickerController.addEvent(window, 'load', initialiseInputs);
		datePickerController.addEvent(window, 'unload', removeInputEvents);

		//]]>
		</script> 

</head>

<body>


    
    	<div style ="height: 650px;background-color: white;">
		
		
             <div class="clear"></div>
        
        <div id="menu-bar-container">
            
            <div id="menu-bar">
            
                <h9>BdBusPortal</h9>
                
            </div>
            
            <div class="clear"></div>
            
            <div id="menu-bar-2-container">
            
                <div id="menu-bar-2">
                
                    <a href="home.html">Home</a>
                    
                    <a href="index.php">Ticket Booking</a>
                    
                   
                    
                     <a href="Buslist.php">BusList</a>
                    
                     <a href="Schedule.php">Schedule</a>
                    
                     <a href="Contact.php">Contact Us</a>
                    
                     <a href="Location.php">Location</a>
                    
                     <a href="FAQ.php">FAQ</a>
                
                </div>
            
            </div>
        
        </div>
        
			  
			  <div id="logo" style="left: 580px;  margin-top: 100px; height: auto;  width: 260px; position: absolute; z-index:4;">
              	
					<h2 class="accordion-header" style="height: 18px; margin-bottom: 15px;  color: rgb(255, 255, 255); background: none repeat scroll 0px 0px rgb(216, 4, 4);">Ticket Booking</h2>
					<div class="accordion-content" style="margin-bottom: 15px;background-color: rgb(216, 4, 4);">
						<form action="selectset.php" method="post" style="margin-bottom:none;">
						<span style="margin-right: 11px;">Select Route: 
						<select name="route" style="width: 191px; margin-left: 15px; border: 3px double #CCCCCC; padding:5px 10px;"/>
						<?php
						include('db.php');
						$result = mysql_query("SELECT * FROM route");
						while($row = mysql_fetch_array($result))
							{
								echo '<option value="'.$row['id'].'">';
								echo $row['route'].'  :'.$row['type'].'  :'.$row['time'];
								echo '</option>';
							}
						?>
						</select>
						</span><br>
						<span style="margin-right: 11px;">Date: 
						<input type="text" class="w8em format-d-m-y highlight-days-67 range-low-today" name="date" id="sd" value="" maxlength="10" readonly="readonly" style="width: 165px; margin-left: 15px; border: 3px double #CCCCCC; padding:5px 10px;"/>
						</span><br>
						<span style="margin-right: 11px;">No. of Passenger: 
						<select name="qty" style="width: 191px; margin-left: 15px; border: 3px double #CCCCCC; padding:5px 10px;">
						<option>1</option>
						<option>2</option>
						<option>3</option>
						<option>4</option>
						<option>5</option>
						<option>6</option>
						<option>7</option>
						<option>8</option>
						<option>9</option>
						</select>
						</span><br><br>
						<input type="submit" id="submit" value="Next" style="height: 34px; margin-left: 15px; width: 191px; padding: 5px; border: 3px double rgb(204, 204, 204);" />
						</form>
						
					</div>
                    
                    
                    
                    
                    
					<h2 class="accordion-header" style="height: 18px; margin-bottom: 15px; color: rgb(255, 255, 255); background: none repeat scroll 0px 0px rgb(216, 4, 4);">Admin Login</h2>
					<div class="accordion-content" style="margin-bottom: 15px;background-color: rgb(216, 4, 4);">
						<form action="login.php" method="post" style="margin-bottom:none;">
						<span style="margin-right: 11px;">Username: <input type="text" name="username" style="width: 165px; margin-left: 15px; border: 3px double #CCCCCC; padding:5px 10px;"/></span><br>
						<span style="margin-right: 11px;">Password: <input type="password" name="password" style="width: 165px; margin-left: 15px; border: 3px double #CCCCCC; padding:5px 10px;"/></span><br><br>
						<input type="submit" id="submit" class="medium gray button" value="Login" style="height: 34px; margin-left: 15px; width: 191px; padding: 5px; border: 3px double rgb(204, 204, 204);" />
						</form>
						
					</div>
					<hr id="article-hr1"  align="left">
					    
		  </div>
		  
        </div>
		
    
	<div class="footer">

                        <p><u>All Rights Reserved By BD Government </u><br><strong>Developed by BDICT-2017</strong></p></div>

	
	

	
	
	
	


</body>
</html>