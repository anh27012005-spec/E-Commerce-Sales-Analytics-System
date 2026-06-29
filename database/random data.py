import random
from datetime import datetime, timedelta

random.seed(42)

output = open("data.sql", "w", encoding="utf-8")

def write(sql):
    output.write(sql + "\n")


# =======================
# CATEGORY
# =======================
category = [
    "Laptop",
    "Smartphone",
    "Tablet",
    "Monitor",
    "Keyboard",
    "Mouse",
    "Headphone",
    "Smartwatch",
    "Camera",
    "Accessory"
]

write("-- =======================")
write("-- Categories")
write("-- =======================")

for c in category:
    write(
        f"INSERT INTO category(categoryName) VALUES ('{c}');"
    )


# =======================
# CUSTOMER
# =======================
first_names = ["Nguyen","Tran","Le","Pham","Hoang","Vu","Do","Bui","Dang","Phan"]
middle_names = ["Van","Thi","Duc","Gia","Minh","Thanh","Quoc","Anh","Bao","Ngoc"]
last_names   = ["An","Binh","Cuong","Dung","Giang","Huy","Khanh","Linh","Nam","Phong","Quan","Son","Trang","Tuan","Vy"]

write("\n-- =======================")
write("-- Customers")
write("-- =======================")

for i in range(1, 501):

    fullName = (
        random.choice(first_names) + " " +
        random.choice(middle_names) + " " +
        random.choice(last_names)
    )

    email = f"customer{i}@gmail.com"

    created = datetime(2023, 1, 1) + timedelta(days=random.randint(0, 730))

    write(
        "INSERT INTO customer(fullName, email, created_at) "
        f"VALUES ('{fullName}', '{email}', '{created.strftime('%Y-%m-%d %H:%M:%S')}');"
    )


# =======================
# PRODUCTS
# =======================
brands = ["Apple","Samsung","Dell","HP","Lenovo","Asus","Acer","MSI","Sony","Logitech"]

product_types = {
    1: ["Laptop", "Notebook", "Ultrabook"],
    2: ["Phone", "Smartphone"],
    3: ["Tablet"],
    4: ["Monitor"],
    5: ["Keyboard"],
    6: ["Mouse"],
    7: ["Headphone"],
    8: ["Watch"],
    9: ["Camera"],
    10: ["Accessory"]
}

prices = {
    1: (15000000, 50000000),
    2: (7000000, 35000000),
    3: (6000000, 25000000),
    4: (2500000, 18000000),
    5: (300000, 3500000),
    6: (200000, 2500000),
    7: (500000, 8000000),
    8: (1500000, 15000000),
    9: (5000000, 60000000),
    10: (50000, 2000000)
}

write("\n-- =======================")
write("-- Products")
write("-- =======================")

product_id = 1

for category_id in range(1, 11):

    for _ in range(30):

        brand = random.choice(brands)
        product = random.choice(product_types[category_id])

        productName = f"{brand} {product} {product_id}"

        low, high = prices[category_id]
        price = random.randrange(low, high, 50000)

        write(
            "INSERT INTO products(productName, price, category_id) "
            f"VALUES ('{productName}', {price}, {category_id});"
        )

        product_id += 1

# =======================
# ORDERS
# =======================

statuses = [
    "PENDING",
    "SHIPPING",
    "DELIVERED",
    "CANCELLED"
]

write("")
write("-- =======================")
write("-- Orders")
write("-- =======================")

order_totals = {}

for order_id in range(1, 5001):

    customer_id = random.randint(1, 500)

    # Thời gian từ 01/01/2024 đến 31/12/2025
    order_date = datetime(2024, 1, 1) + timedelta(
        days=random.randint(0, 730),
        hours=random.randint(0, 23),
        minutes=random.randint(0, 59),
        seconds=random.randint(0, 59)
    )

    status = random.choices(
        statuses,
        weights=[10, 20, 65, 5]
    )[0]

    order_totals[order_id] = 0

    write(
        "INSERT INTO orders(customer_id, order_date, total_amount, status) "
        f"VALUES ({customer_id}, "
        f"'{order_date.strftime('%Y-%m-%d %H:%M:%S')}', "
        f"0, "
        f"'{status}');"
    )



# =======================
# ORDER ITEMS
# =======================

write("")
write("-- =======================")
write("-- Order Items")
write("-- =======================")

for order_id in range(1, 5001):

    # Mỗi đơn có từ 2 đến 5 sản phẩm
    item_count = random.randint(2, 5)

    used_products = set()

    for _ in range(item_count):

        product_id = random.randint(1, 300)

        while product_id in used_products:
            product_id = random.randint(1, 300)

        used_products.add(product_id)

        category_id = ((product_id - 1) // 30) + 1

        low, high = prices[category_id]

        unit_price = random.randrange(low, high, 50000)

        quantity = random.randint(1, 3)

        total = unit_price * quantity

        order_totals[order_id] += total

        write(
            "INSERT INTO order_item(orderId, productId, quantity, unit_price) "
            f"VALUES ({order_id}, {product_id}, {quantity}, {unit_price});"
        )

# =======================
# UPDATE TOTAL AMOUNT
# =======================

write("")
write("-- =======================")
write("-- Update Orders")
write("-- =======================")

for order_id, total in order_totals.items():

    write(
        f"UPDATE orders "
        f"SET total_amount = {total} "
        f"WHERE orderId = {order_id};"
    )


output.close()

print("DONE")