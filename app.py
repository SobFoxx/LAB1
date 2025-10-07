# app.py - Flask API for basic arithmetic operations (returns JSON responses):contentReference[oaicite:0]{index=0}
from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/add')
def add():
    try:
        a = float(request.args.get('a', 0))
        b = float(request.args.get('b', 0))
    except ValueError:
        return jsonify(error="Invalid input"), 400
    return jsonify(result=a + b)

@app.route('/subtract')
def subtract():
    try:
        a = float(request.args.get('a', 0))
        b = float(request.args.get('b', 0))
    except ValueError:
        return jsonify(error="Invalid input"), 400
    return jsonify(result=a - b)

@app.route('/multiply')
def multiply():
    try:
        a = float(request.args.get('a', 0))
        b = float(request.args.get('b', 0))
    except ValueError:
        return jsonify(error="Invalid input"), 400
    return jsonify(result=a * b)

@app.route('/divide')
def divide():
    try:
        a = float(request.args.get('a', 0))
        b = float(request.args.get('b', 0))
    except ValueError:
        return jsonify(error="Invalid input"), 400
    if b == 0:
        return jsonify(error="Division by zero"), 400
    return jsonify(result=a / b)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
