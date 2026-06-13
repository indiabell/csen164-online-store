# README

# Online Store Extension

## Project Description

This project is an extension of the online store application developed in class for CSEN 164. The application allows users to browse products, search for products by name, add products to a shopping cart, save favorite products, and place orders. The application also includes user authentication and authorization, ensuring that users can only access their own account information, favorites, carts, and order history.

Administrators have access to product management tools and can view information about all users and orders.

---

## Main Features

### User Accounts

* User registration (sign up)
* User login and logout
* Password hashing using bcrypt
* Session-based authentication

### Product Catalog

* Browse available products
* View detailed product information
* Search products by name

### Shopping Cart

* Add products to cart
* View cart contents in sidebar
* Checkout system
* Cart tied to individual user accounts

### Order History

* Orders are associated with users
* Users can view their own order history
* Users cannot view other users' orders
* Administrators can view all orders

### Favorites / Wishlist

* Users can save products to favorites
* Users can remove products from favorites
* Users can view their personal favorites list
* Users cannot modify another user's favorites

### Administration

* Create products
* Edit products
* Delete products
* View all users
* View all orders

---

## Models and Associations

### User

* has_one :cart
* has_many :orders
* has_many :favorites
* has_many :favorite_products, through: :favorites

### Product

* has_many :cartitems
* has_many :favorites

### Cart

* belongs_to :user
* has_many :cartitems

### Cartitem

* belongs_to :cart
* belongs_to :product
* belongs_to :order (optional)

### Order

* belongs_to :user
* has_many :cartitems

### Favorite

* belongs_to :user
* belongs_to :product

---

## How to Run the Application

1. Clone the repository:

```bash
git clone <repository-url>
cd myapp
```

2. Install dependencies:

```bash
bundle install
```

3. Create and populate the database:

```bash
rails db:migrate
rails db:seed
```

4. Start the Rails server:

```bash
rails server
```

5. Open a browser and navigate to:

```text
http://localhost:3000
```

---

## Sample Accounts

### Administrator

Email:

```text
admin@scu.edu
```

Password:

```text
password1
```

### Regular User

Email:

```text
user@scu.edu
```

Password:

```text
password2
```

---

## How to Use

Try the following actions:

* Login or create an account
* Add an item(s) to favorites
* Add an item(s) to cart
* Checkout card / create order
* Check out what orders / users look like from admin view

---

## Known Limitations

This project was tested from a developer perspective, including testing authentication, authorization, shopping cart functionality, order creation, favorites, and product management. However, because development and testing were performed by a single developer (myself), there may still be user interaction scenarios that were not fully explored.

The application does not include advanced production features such as payment processing, inventory management, email notifications, password recovery, or comprehensive automated test coverage.

Additionally, some administrative actions (such as deleting products that appear in historical orders) are intentionally restricted to preserve order history and maintain database integrity.