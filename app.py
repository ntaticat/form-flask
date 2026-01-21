import os
from flask import Flask, request, render_template, redirect, url_for, flash
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)


app.secret_key = os.getenv("FLASK_SECRET", "MYDEFAULTSECURESECRET")

@app.route("/", methods=["GET"])
def get_home():
  return render_template("index.html")


@app.route("/", methods=["POST"])
def post_home():
  secreto = request.form.get("secreto")
  flash(f"El secreto '{secreto}' se registró exitosamente :)")
  return redirect(url_for("get_home"))

if __name__ == "__main__":
  app.run(host="0.0.0.0",port=8000,debug=True)