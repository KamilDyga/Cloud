from flask import Flask, jsonify
import datetime
app = Flask(__name__)

@app.route('/')
def hello():
    today = datetime.date.today().strftime("%Y-%m-%d")
    return jsonify(message=f"Hello world! Today is {today}")

@app.route('/health')
def health():
    return jsonify(status="UP"), 200

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=8080)