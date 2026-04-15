from bottle import *
import requests

application=Bottle()
@application.route("/",method=["GET","POST"])
def home():
	if request.method=="POST":
		url="https://api.exchangerate-api.com/v4/latest/USD"
		res=requests.get(url)
		data=res.json()
		dollar=data["rates"]["INR"]
		amt=float(requesst.forms.get("amt"))
		air=amt* dollar
		msg="/u20b9"+str(round(air,2))
		return template("home",msg="")
	else:
		return template("home",msg="")


run(application,debug=True,reloader=True,port=4050)