from flask import Flask, request, redirect
import mysql.connector

app = Flask(__name__)

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="hotel_management"
)

cursor = db.cursor()

@app.route('/order_food', methods=['POST'])
def order_food():
    food_price = request.form['food']
    qty = int(request.form['qty'])

    total = int(food_price) * qty

    cursor.execute("INSERT INTO food_orders (price, quantity, total) VALUES (%s,%s,%s)",
                   (food_price, qty, total))
    db.commit()

    return "Order Placed Successfully!"

app.run(debug=True)