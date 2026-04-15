<html>
	<head>
		<title>	Live Currency Converter</title>
		<style>
		*{font-size:40px;text-align:center;margin:auto}
		body{background-color:azure;}
		h2{border:solid;	width:80%}
		</style>
	</head>
	<body>
		<br/>
		<h1>Live Currency Converter</h1>
		<br/>
		<forms method="POST">
			<input type="number"	 step="any"	name="amt"
			placeholder="enter amt in $"	required/>
			<br/><br/>
			<input type="submit"	value="Convert to &#8377"/>
		</form>
		<br/>
		
		% if msg:
			<h2>{{msg}}</h2>
		%end
	</body>
<html>